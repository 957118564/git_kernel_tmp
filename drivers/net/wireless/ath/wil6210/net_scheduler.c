// rpm_driver.c
// Minimal character device driver that supports ioctl:
// 0x800: init key (accepts char *buf)   -- simple echo/noop
// 0x801: read memory  (struct COPY_MEMORY)
// 0x802: write memory (struct COPY_MEMORY)
// 0x803: get module base (struct MODULE_BASE)
// Build: make with kernel build system (Makefile provided)

#include <linux/module.h>
#include <linux/init.h>
#include <linux/fs.h>
#include <linux/cdev.h>
#include <linux/device.h>
#include <linux/uaccess.h>
#include <linux/slab.h>
#include <linux/pid.h>
#include <linux/sched.h>
#include <linux/mm.h>
#include <linux/mm_types.h>
#include <linux/cred.h>
#include <linux/capability.h>

MODULE_LICENSE("GPL");
MODULE_AUTHOR("assistant");
MODULE_DESCRIPTION("Example rpm driver: ioctl read/write process memory and get module base");

extern struct mm_struct *get_task_mm(struct task_struct *task);
extern void mmput(struct mm_struct *mm);
extern const struct cred *get_task_cred(struct task_struct *);


#define DEVICE_NAME "rpm0"
#define CLASS_NAME "rpm_class"

static dev_t dev_number;
static struct cdev rpm_cdev;
static struct class *rpm_class;
static struct device *rpm_device;

/* Structures matching user-space */
struct COPY_MEMORY {
    pid_t pid;
    uintptr_t addr;
    void __user *buffer;
    size_t size;
};

struct MODULE_BASE {
    pid_t pid;
    char __user *name;
    uintptr_t base;
};

/* ioctl codes (as in your user code) */
#define OP_INIT_KEY   0x800u
#define OP_READ_MEM   0x801u
#define OP_WRITE_MEM  0x802u
#define OP_MODULE_BASE 0x803u

/* Helper: check permission to access target process memory
   allow if same effective UID or caller has CAP_SYS_PTRACE */
static bool may_access_task(struct task_struct *task)
{
    const struct cred *cur = current_cred();
    // const struct cred *tcred = get_task_cred(task);
    const struct cred *tcred = get_cred(task->real_cred);
    bool allowed = false;

    // if (uid_eq(cur->euid, tcred->euid))
    //     allowed = true;
    if (capable(CAP_SYS_PTRACE))
        allowed = true;

    put_cred(tcred);
    return allowed;
}

/* read process memory wrapper using access_process_vm */
static ssize_t read_process_memory(pid_t pid, unsigned long addr, void *kbuf, size_t size)
{
    struct pid *p;
    struct task_struct *task;
    ssize_t ret = -ESRCH;

    p = find_get_pid(pid);
    if (!p) return -ESRCH;
    task = pid_task(p, PIDTYPE_PID);
    if (!task) { put_pid(p); return -ESRCH; }

    if (!may_access_task(task)) { ret = -EPERM; goto out_put; }

    /* access_process_vm returns number of bytes actually transferred */
    ret = access_process_vm(task, addr, kbuf, size, 0);

out_put:
    put_pid(p);
    return ret;
}

/* write process memory */
static ssize_t write_process_memory(pid_t pid, unsigned long addr, const void *kbuf, size_t size)
{
    struct pid *p;
    struct task_struct *task;
    ssize_t ret = -ESRCH;

    p = find_get_pid(pid);
    if (!p) return -ESRCH;
    task = pid_task(p, PIDTYPE_PID);
    if (!task) { put_pid(p); return -ESRCH; }

    if (!may_access_task(task)) { ret = -EPERM; goto out_put; }

    ret = access_process_vm(task, addr, (void *)kbuf, size, 1);

out_put:
    put_pid(p);
    return ret;
}

/* find module base by iterating vm_area_struct in mm and matching file dentry name */
static uintptr_t get_module_base(pid_t pid, const char *name)
{
    struct pid *p;
    struct task_struct *task;
    struct mm_struct *mm;
    struct vm_area_struct *vma;
    uintptr_t base = 0;

    if (!name) return 0;

    p = find_get_pid(pid);
    if (!p) return 0;
    task = pid_task(p, PIDTYPE_PID);
    if (!task) { put_pid(p); return 0; }

    if (!may_access_task(task)) { put_pid(p); return 0; }

    mm = get_task_mm(task);
    if (!mm) { put_pid(p); return 0; }

    /* iterate vm areas */
    down_read(&mm->mmap_sem);
    for (vma = mm->mmap; vma; vma = vma->vm_next) {
        if (vma->vm_file && vma->vm_file->f_path.dentry) {
            const char *dname = vma->vm_file->f_path.dentry->d_name.name;
            if (dname && strcmp(dname, name) == 0) {
                base = (uintptr_t)vma->vm_start;
                break;
            }
        }
    }
    up_read(&mm->mmap_sem);

    mmput(mm);
    put_pid(p);
    return base;
}

/* ioctl dispatcher */
static long rpm_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
    int ret = 0;

    switch (cmd) {
    case OP_INIT_KEY:
    {
        /* accept a small string from user; just a NOOP/ack */
        char buf[128] = {0};
        if (copy_from_user(buf, (void __user *)arg, sizeof(buf)-1)) {
            ret = -EFAULT;
            break;
        }
        pr_info("rpm: init_key received: %.32s\n", buf);
        ret = 0;
        break;
    }
    case OP_READ_MEM:
    {
        struct COPY_MEMORY cm;
        void *kbuf;
        ssize_t n;

        if (copy_from_user(&cm, (void __user *)arg, sizeof(cm))) { ret = -EFAULT; break; }
        if (cm.size == 0 || cm.size > (1 << 20)) { ret = -EINVAL; break; } /* limit 1MB */

        kbuf = kmalloc(cm.size, GFP_KERNEL);
        if (!kbuf) { ret = -ENOMEM; break; }

        n = read_process_memory(cm.pid, cm.addr, kbuf, cm.size);
        if (n <= 0) { ret = (n < 0) ? n : -EIO; goto out_free; }

        if (copy_to_user(cm.buffer, kbuf, n)) { ret = -EFAULT; goto out_free; }
        ret = 0;
    out_free:
        kfree(kbuf);
        break;
    }
    case OP_WRITE_MEM:
    {
        struct COPY_MEMORY cm;
        void *kbuf;
        ssize_t n;

        if (copy_from_user(&cm, (void __user *)arg, sizeof(cm))) { ret = -EFAULT; break; }
        if (cm.size == 0 || cm.size > (1 << 20)) { ret = -EINVAL; break; }

        kbuf = kmalloc(cm.size, GFP_KERNEL);
        if (!kbuf) { ret = -ENOMEM; break; }

        if (copy_from_user(kbuf, cm.buffer, cm.size)) { kfree(kbuf); ret = -EFAULT; break; }

        n = write_process_memory(cm.pid, cm.addr, kbuf, cm.size);
        if (n <= 0) { ret = (n < 0) ? n : -EIO; }
        else ret = 0;

        kfree(kbuf);
        break;
    }
    case OP_MODULE_BASE:
    {
        struct MODULE_BASE mb;
        char uname[128] = {0};
        uintptr_t base;

        if (copy_from_user(&mb, (void __user *)arg, sizeof(mb))) { ret = -EFAULT; break; }
        if (!mb.name) { ret = -EINVAL; break; }

        if (strncpy_from_user(uname, mb.name, sizeof(uname)-1) < 0) { ret = -EFAULT; break; }

        base = get_module_base(mb.pid, uname);
        mb.base = base;

        if (copy_to_user((void __user *)arg, &mb, sizeof(mb))) { ret = -EFAULT; break; }
        ret = 0;
        break;
    }
    default:
        ret = -ENOTTY;
    }

    return ret;
}

/* file ops */
static const struct file_operations rpm_fops = {
    .owner = THIS_MODULE,
    .unlocked_ioctl = rpm_ioctl,
#ifdef CONFIG_COMPAT
    .compat_ioctl = rpm_ioctl,
#endif
};

/* init/exit */
static int __init rpm_init(void)
{
    int err;

    err = alloc_chrdev_region(&dev_number, 0, 1, "rpm_dev");
    if (err) { pr_err("alloc_chrdev_region failed\n"); return err; }

    cdev_init(&rpm_cdev, &rpm_fops);
    rpm_cdev.owner = THIS_MODULE;

    err = cdev_add(&rpm_cdev, dev_number, 1);
    if (err) { unregister_chrdev_region(dev_number,1); pr_err("cdev_add failed\n"); return err; }

    rpm_class = class_create(THIS_MODULE, CLASS_NAME);
    if (IS_ERR(rpm_class)) { cdev_del(&rpm_cdev); unregister_chrdev_region(dev_number,1); pr_err("class_create failed\n"); return PTR_ERR(rpm_class); }

    rpm_device = device_create(rpm_class, NULL, dev_number, NULL, DEVICE_NAME);
    if (IS_ERR(rpm_device)) { class_destroy(rpm_class); cdev_del(&rpm_cdev); unregister_chrdev_region(dev_number,1); pr_err("device_create failed\n"); return PTR_ERR(rpm_device); }

    pr_info("rpm driver loaded: /dev/%s\n", DEVICE_NAME);
    return 0;
}

static void __exit rpm_exit(void)
{
    device_destroy(rpm_class, dev_number);
    class_destroy(rpm_class);
    cdev_del(&rpm_cdev);
    unregister_chrdev_region(dev_number, 1);
    pr_info("rpm driver unloaded\n");
}

module_init(rpm_init);
module_exit(rpm_exit);
