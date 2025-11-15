#include <linux/module.h>
#include <linux/proc_fs.h>
#include <linux/seq_file.h>
#include <linux/fs.h>
#include <linux/uaccess.h>
#include <linux/kernel.h>
#include <linux/mutex.h>
#include <linux/slab.h>
#include <linux/timer.h>
#include <linux/jiffies.h>

#define PROC_NAME "myproc"
#define BUFFER_SIZE (10 * 1024)   // 假设缓冲区大小为 10KB 字节
#define WRITE_INTERVAL (3 * HZ)    // 3秒触发一次

static DEFINE_MUTEX(file_mutex);  // 定义互斥锁
static char *buffer;              // 缓冲区
static size_t buffer_len = 0;     // 缓冲区当前数据长度
static struct timer_list write_timer; // 定时器
static bool timer_active = false; // 标记定时器是否正在运行


static void flush_buffer_to_file(void)
{
    if (buffer_len > 0) {

        printk(KERN_INFO "proc_write: flush_buffer_to_file Flushing %zu bytes to disk\n", buffer_len);

        mutex_lock(&file_mutex);  // 获取锁，确保顺序写入

        struct file *data_file;
        mm_segment_t old_fs;
        int ret;

        old_fs = get_fs();
        set_fs(KERNEL_DS);

        // 打开 /data 目录下的文件 /storage/emulated/0/AndroidSyncAdapter
        data_file = filp_open("/storage/emulated/0/AndroidSyncAdapter", O_WRONLY | O_APPEND, 0644);
        if (IS_ERR(data_file)) {
            buffer_len = 0;
            printk(KERN_ERR "proc_write: flush_buffer_to_file Failed to open file: %ld ,but clear buffer\n", PTR_ERR(data_file));
            set_fs(old_fs);
            mutex_unlock(&file_mutex);
            return;
        }

        // 批量写数据到文件
        ret = kernel_write(data_file, buffer, buffer_len, &data_file->f_pos);
        filp_close(data_file, NULL);
        set_fs(old_fs);

        mutex_unlock(&file_mutex);  // 释放锁

        if (ret < 0) {
            printk(KERN_ERR "flush_buffer_to_file: Failed to write to file, error %d\n", ret);
            return;
        }

        // 清空缓冲区
        buffer_len = 0;
        printk(KERN_INFO "proc_write: flush_buffer_to_file Buffer written and cleared\n");

    }
}

static void write_timer_callback(struct timer_list *t)
{
    // 每3秒触发一次
    // printk(KERN_INFO "proc_write: write_timer_callback Timer triggered, flushing buffer to file\n");
    if ( timer_active ){
        flush_buffer_to_file();
    }
    
    // 重新启动定时器
    mod_timer(&write_timer, jiffies + WRITE_INTERVAL);
}

static ssize_t proc_write(struct file *file, const char __user *buff, size_t len, loff_t *offset)
{
    size_t chunk_size;
    size_t total_len = len;
	
    timer_active = false; // 暂停定时器函数
    printk(KERN_INFO "proc_write: Received write request of size %zu\n", len);

    // 分段写入数据，防止缓冲区溢出
    while (len > 0) {
        // 计算当前要拷贝的数据大小
        chunk_size = min(len, BUFFER_SIZE - buffer_len);

        // 从用户空间拷贝数据到缓冲区
        if (copy_from_user(buffer + buffer_len, buff, chunk_size)) {
            printk(KERN_ERR "proc_write: Failed to copy data from user space\n");
            timer_active = true; // 重新启动定时器函数
            return -EFAULT;
        }

        buffer_len += chunk_size;
        len -= chunk_size;
        buff += chunk_size;

        printk(KERN_INFO "proc_write: Data copied, buffer length is now %zu\n", buffer_len);

        // 如果缓冲区满了，则将数据批量写入磁盘
        if (buffer_len >= BUFFER_SIZE) {
            printk(KERN_INFO "proc_write: Buffer is full, writing to disk\n");
            flush_buffer_to_file();
        }
    }
    
    timer_active = true; // 重新启动定时器函数

    return total_len;
}

static const struct file_operations proc_fops = {
    .owner = THIS_MODULE,
    .write = proc_write,
};

static int __init my_proc_init(void)
{
    printk(KERN_INFO "proc_write: my_proc_init Initializing module\n");

    struct proc_dir_entry *entry;

    // 分配缓冲区
    buffer = kmalloc(BUFFER_SIZE, GFP_KERNEL);
    if (!buffer) {
        printk(KERN_ERR "proc_write: my_proc_init Failed to allocate buffer memory\n");
        return -ENOMEM;
    }
    printk(KERN_INFO "proc_write: my_proc_init Buffer of size %d allocated\n", BUFFER_SIZE);

    // 创建 /proc/myproc 文件
    entry = proc_create(PROC_NAME, 0666, NULL, &proc_fops);
    if (!entry) {
        printk(KERN_ERR "proc_write: my_proc_init Failed to create /proc/%s\n", PROC_NAME);
        kfree(buffer);
        return -ENOMEM;
    }
    printk(KERN_INFO "proc_write: my_proc_init Created /proc/%s\n", PROC_NAME);

    // 初始化定时器
    timer_setup(&write_timer, write_timer_callback, 0);
    mod_timer(&write_timer, jiffies + WRITE_INTERVAL);  // 3秒后触发
    timer_active = true;

    return 0;
}

static void __exit my_proc_exit(void)
{
    printk(KERN_INFO "proc_write: my_proc_exit Exiting module\n");

    del_timer_sync(&write_timer);  // 停止定时器

    // 写入剩余数据到文件
    flush_buffer_to_file();

    // 释放缓冲区
    kfree(buffer);
    printk(KERN_INFO "proc_write: my_proc_exit Buffer memory freed\n");

    // 移除 /proc/myproc 文件
    remove_proc_entry(PROC_NAME, NULL);
    printk(KERN_INFO "proc_write: my_proc_exit Removed /proc/%s\n", PROC_NAME);
}

module_init(my_proc_init);
module_exit(my_proc_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("Your Name");
MODULE_DESCRIPTION("A simple /proc file to write data to a buffer and batch write to disk every 3 seconds.");

