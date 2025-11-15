cmd_firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o := ccache clang -Wp,-MD,firmware/novatek/.shenchao_2nd_nt36672a_miui_f7b.bin.gen.o.d -nostdinc -isystem /data/tsinghua/android_kernel/prebuilts/clang/host/linux-x86/clang-r547379/lib/clang/20/include -I../arch/arm64/include -I./arch/arm64/include/generated  -I../include -I./include -I../arch/arm64/include/uapi -I./arch/arm64/include/generated/uapi -I../include/uapi -I./include/generated/uapi -include ../include/linux/kconfig.h -D__KERNEL__ -Qunused-arguments -mlittle-endian -DKASAN_SHADOW_SCALE_SHIFT=3 -D__ASSEMBLY__ --target=aarch64-linux-gnu --prefix=/data/tsinghua/android_kernel/prebuilts/tc//bin/aarch64-linux-gnu- --gcc-toolchain=/data/tsinghua/android_kernel/prebuilts/tc -Wno-misleading-indentation -Wno-bool-operation -Wno-unsequenced -fno-PIE -DCONFIG_AS_LSE=1 -DCONFIG_VDSO32=1 -DKASAN_SHADOW_SCALE_SHIFT=3 -DCC_HAVE_ASM_GOTO   -c -o firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.S

source_firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o := firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.S

deps_firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o := \
  ../include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/enable/warn/deprecated.h) \

firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o: $(deps_firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o)

$(deps_firmware/novatek/shenchao_2nd_nt36672a_miui_f7b.bin.gen.o):
