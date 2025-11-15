cmd_techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.o := ccache clang -Wp,-MD,techpack/audio/asoc/codecs/wcd934x/.wcd934x-tables.o.d -nostdinc -isystem /data/tsinghua/android_kernel/prebuilts/clang/host/linux-x86/clang-r547379/lib/clang/20/include -I../arch/arm64/include -I./arch/arm64/include/generated  -I../include -I./include -I../arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I../include/uapi -I./include/generated/uapi -include ../include/linux/kconfig.h -I../techpack/audio/include/uapi -I../techpack/audio/include  -I../techpack/audio/asoc/codecs -Itechpack/audio/asoc/codecs -D__KERNEL__ -Qunused-arguments -mlittle-endian -DKASAN_SHADOW_SCALE_SHIFT=3 -DANI_LITTLE_BYTE_ENDIAN -DANI_LITTLE_BIT_ENDIAN -DDOT11F_LITTLE_ENDIAN_HOST -DANI_COMPILER_TYPE_GCC -DANI_OS_TYPE_ANDROID=6 -DPTT_SOCK_SVC_ENABLE -Wall -Werror -D__linux__ -DANI_LITTLE_BYTE_ENDIAN -DANI_LITTLE_BIT_ENDIAN -DDOT11F_LITTLE_ENDIAN_HOST -DANI_COMPILER_TYPE_GCC -DANI_OS_TYPE_ANDROID=6 -DPTT_SOCK_SVC_ENABLE -Wall -Werror -D__linux__ -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -Werror-implicit-function-declaration -Wno-format-security -Wno-unknown-warning-option -std=gnu89 --target=aarch64-linux-gnu --prefix=/data/tsinghua/android_kernel/prebuilts/tc//bin/aarch64-linux-gnu- --gcc-toolchain=/data/tsinghua/android_kernel/prebuilts/tc -Wno-misleading-indentation -Wno-bool-operation -Wno-unsequenced -fno-PIE -mgeneral-regs-only -DCONFIG_AS_LSE=1 -DCONFIG_VDSO32=1 -fno-asynchronous-unwind-tables -fno-pic -DCONFIG_ARCH_SUPPORTS_INT128 -Wno-asm-operand-widths -DKASAN_SHADOW_SCALE_SHIFT=3 -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Wno-address-of-packed-member -Wno-attribute-alias -O3 -pipe --param=allow-store-data-races=0 -DCC_HAVE_ASM_GOTO -Wframe-larger-than=2048 -fstack-protector-strong -Wno-format-invalid-specifier -Wno-gnu -Wno-duplicate-decl-specifier -Wno-undefined-optimized -Wno-tautological-constant-out-of-range-compare -Wno-sometimes-uninitialized -Wno-tautological-compare -mno-global-merge -fno-delete-null-pointer-checks -Wno-unused-but-set-variable -Wno-unused-const-variable -Wno-dangling-pointer -fno-omit-frame-pointer -fno-optimize-sibling-calls -g -ffunction-sections -fdata-sections -Wno--Wdeclaration-after-statement -Wno-pointer-sign -Wno-stringop-truncation -Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-restrict -Wno-maybe-uninitialized -fno-strict-overflow -fno-merge-all-constants -fno-stack-check -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init -fno-builtin-wcslen -fmacro-prefix-map=../= -Wno-packed-not-aligned -Wno-initializer-overrides -Wno-unused-value -Wno-format -Wno-sign-compare -Wno-format-zero-length -Wno-uninitialized -Wno-pointer-to-enum-cast -Wno-unaligned-access -Wno-cast-function-type-strict -Wno-enum-compare-conditional -Wno-enum-enum-conversion  -I/data/tsinghua/android_kernel/kernel_xiaomi_violet/out/kernel/msm-4.14/techpack/audio/include  -I/data/tsinghua/android_kernel/kernel_xiaomi_violet/out/kernel/msm-4.14/techpack/audio/include/uapi -Wmaybe-uninitialized -Wheader-guard    -DKBUILD_BASENAME='"wcd934x_tables"'  -DKBUILD_MODNAME='"wcd_core_dlkm"' -c -o techpack/audio/asoc/codecs/wcd934x/.tmp_wcd934x-tables.o ../techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.c

source_techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.o := ../techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.c

deps_techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.o := \
    $(wildcard include/config/ctl/0.h) \
    $(wildcard include/config/ctl/1.h) \
    $(wildcard include/config/ctl/2.h) \
    $(wildcard include/config/ctl/3.h) \
    $(wildcard include/config/ctl/4.h) \
    $(wildcard include/config/1.h) \
    $(wildcard include/config/2.h) \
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
  ../include/linux/types.h \
    $(wildcard include/config/have/uid16.h) \
    $(wildcard include/config/uid16.h) \
    $(wildcard include/config/lbdaf.h) \
    $(wildcard include/config/arch/dma/addr/t/64bit.h) \
    $(wildcard include/config/phys/addr/t/64bit.h) \
    $(wildcard include/config/64bit.h) \
  ../include/uapi/linux/types.h \
  arch/arm64/include/generated/uapi/asm/types.h \
  ../include/uapi/asm-generic/types.h \
  ../include/asm-generic/int-ll64.h \
  ../include/uapi/asm-generic/int-ll64.h \
  ../arch/arm64/include/uapi/asm/bitsperlong.h \
  ../include/asm-generic/bitsperlong.h \
  ../include/uapi/asm-generic/bitsperlong.h \
  ../include/uapi/linux/posix_types.h \
  ../include/linux/stddef.h \
  ../include/uapi/linux/stddef.h \
  ../arch/arm64/include/uapi/asm/posix_types.h \
  ../include/uapi/asm-generic/posix_types.h \
  ../techpack/audio/include/asoc/wcd934x_registers.h \

techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.o: $(deps_techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.o)

$(deps_techpack/audio/asoc/codecs/wcd934x/wcd934x-tables.o):
