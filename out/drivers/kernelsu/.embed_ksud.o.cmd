cmd_drivers/kernelsu/embed_ksud.o := ccache clang -Wp,-MD,drivers/kernelsu/.embed_ksud.o.d -nostdinc -isystem /data/tsinghua/android_kernel/prebuilts/clang/host/linux-x86/clang-r547379/lib/clang/20/include -I../arch/arm64/include -I./arch/arm64/include/generated  -I../include -I./include -I../arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I../include/uapi -I./include/generated/uapi -include ../include/linux/kconfig.h  -I../drivers/kernelsu -Idrivers/kernelsu -D__KERNEL__ -Qunused-arguments -mlittle-endian -DKASAN_SHADOW_SCALE_SHIFT=3 -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -Werror-implicit-function-declaration -Wno-format-security -Wno-unknown-warning-option -std=gnu89 --target=aarch64-linux-gnu --prefix=/data/tsinghua/android_kernel/prebuilts/tc//bin/aarch64-linux-gnu- --gcc-toolchain=/data/tsinghua/android_kernel/prebuilts/tc -Wno-misleading-indentation -Wno-bool-operation -Wno-unsequenced -fno-PIE -mgeneral-regs-only -DCONFIG_AS_LSE=1 -DCONFIG_VDSO32=1 -fno-asynchronous-unwind-tables -fno-pic -DCONFIG_ARCH_SUPPORTS_INT128 -Wno-asm-operand-widths -DKASAN_SHADOW_SCALE_SHIFT=3 -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Wno-address-of-packed-member -Wno-attribute-alias -O3 -pipe --param=allow-store-data-races=0 -DCC_HAVE_ASM_GOTO -Wframe-larger-than=2048 -fstack-protector-strong -Wno-format-invalid-specifier -Wno-gnu -Wno-duplicate-decl-specifier -Wno-undefined-optimized -Wno-tautological-constant-out-of-range-compare -Wno-sometimes-uninitialized -Wno-tautological-compare -mno-global-merge -fno-delete-null-pointer-checks -Wno-unused-but-set-variable -Wno-unused-const-variable -Wno-dangling-pointer -fno-omit-frame-pointer -fno-optimize-sibling-calls -g -ffunction-sections -fdata-sections -Wno--Wdeclaration-after-statement -Wno-pointer-sign -Wno-stringop-truncation -Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-restrict -Wno-maybe-uninitialized -fno-strict-overflow -fno-merge-all-constants -fno-stack-check -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init -fno-builtin-wcslen -fmacro-prefix-map=../= -Wno-packed-not-aligned -Wno-initializer-overrides -Wno-unused-value -Wno-format -Wno-sign-compare -Wno-format-zero-length -Wno-uninitialized -Wno-pointer-to-enum-cast -Wno-unaligned-access -Wno-cast-function-type-strict -Wno-enum-compare-conditional -Wno-enum-enum-conversion  -I../security/selinux  -I../security/selinux/include  -I./security/selinux -include ../include/uapi/asm-generic/errno.h -DKSU_VERSION=13605 -DKSU_VERSION_FULL=\"v4.0.0-a3c7254b@suksu\" -DKSU_COMPAT_HAS_CURRENT_SID -DKSU_COMPAT_HAS_SELINUX_STATE -DKSU_COMPAT_ATOMIC_LONG -DKSU_COMPAT_HAS_NONCONST_CRED -DKSU_OPTIONAL_KERNEL_READ -DKSU_OPTIONAL_KERNEL_WRITE -DKSU_HAS_PATH_UMOUNT -Wno-implicit-function-declaration -Wno-strict-prototypes -Wno-int-conversion -Wno-gcc-compat -Wno-declaration-after-statement -Wno-unused-function    -DKBUILD_BASENAME='"embed_ksud"'  -DKBUILD_MODNAME='"kernelsu"' -c -o drivers/kernelsu/.tmp_embed_ksud.o ../drivers/kernelsu/embed_ksud.c

source_drivers/kernelsu/embed_ksud.o := ../drivers/kernelsu/embed_ksud.c

deps_drivers/kernelsu/embed_ksud.o := \
  ../include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/enable/warn/deprecated.h) \
  ../include/linux/compiler-gcc.h \
    $(wildcard include/config/optimize/inlining.h) \
    $(wildcard include/config/retpoline.h) \
    $(wildcard include/config/arm64.h) \
    $(wildcard include/config/gcov/kernel.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  ../include/linux/compiler-clang.h \
    $(wildcard include/config/lto/clang.h) \
    $(wildcard include/config/ftrace/mcount/record.h) \
  ../include/uapi/asm-generic/errno.h \
  ../include/uapi/asm-generic/errno-base.h \

drivers/kernelsu/embed_ksud.o: $(deps_drivers/kernelsu/embed_ksud.o)

$(deps_drivers/kernelsu/embed_ksud.o):
