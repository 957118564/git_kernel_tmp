cmd_net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o := ccache clang -Wp,-MD,net/wireguard/crypto/zinc/chacha20/.chacha20-arm64.o.d -nostdinc -isystem /data/tsinghua/android_kernel/prebuilts/clang/host/linux-x86/clang-r547379/lib/clang/20/include -DCOMPAT_VERSION=4 -DCOMPAT_PATCHLEVEL=14 -DCOMPAT_SUBLEVEL=356 -I../net/wireguard/compat/version -I../arch/arm64/include -I./arch/arm64/include/generated  -I../include -I./include -I../arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I../include/uapi -I./include/generated/uapi -include ../include/linux/kconfig.h -D__KERNEL__ -Qunused-arguments -mlittle-endian -DKASAN_SHADOW_SCALE_SHIFT=3 -D__ASSEMBLY__ --target=aarch64-linux-gnu --prefix=/data/tsinghua/android_kernel/prebuilts/tc//bin/aarch64-linux-gnu- --gcc-toolchain=/data/tsinghua/android_kernel/prebuilts/tc -Wno-misleading-indentation -Wno-bool-operation -Wno-unsequenced -fno-PIE -DCONFIG_AS_LSE=1 -DCONFIG_VDSO32=1 -DKASAN_SHADOW_SCALE_SHIFT=3 -DCC_HAVE_ASM_GOTO -include ../net/wireguard/compat/compat-asm.h -DMODULE  -c -o net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o net/wireguard/crypto/zinc/chacha20/chacha20-arm64.S

source_net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o := net/wireguard/crypto/zinc/chacha20/chacha20-arm64.S

deps_net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o := \
    $(wildcard include/config/kernel/mode/neon.h) \
  ../include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/enable/warn/deprecated.h) \
  ../net/wireguard/compat/compat-asm.h \
  ../include/linux/linkage.h \
  ../include/linux/stringify.h \
  ../include/linux/export.h \
    $(wildcard include/config/have/underscore/symbol/prefix.h) \
    $(wildcard include/config/modules.h) \
    $(wildcard include/config/modversions.h) \
    $(wildcard include/config/module/rel/crcs.h) \
    $(wildcard include/config/trim/unused/ksyms.h) \
    $(wildcard include/config/unused/symbols.h) \
  ../arch/arm64/include/asm/linkage.h \
  ../net/wireguard/compat/version/linux/version.h \
  include/generated/uapi/linux/version.h \

net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o: $(deps_net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o)

$(deps_net/wireguard/crypto/zinc/chacha20/chacha20-arm64.o):
