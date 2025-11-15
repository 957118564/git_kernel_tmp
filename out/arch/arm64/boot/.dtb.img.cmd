cmd_arch/arm64/boot/dtb.img := (cat arch/arm64/boot/dts/xiaomi/violet-sm6150.dtb > arch/arm64/boot/dtb.img) || (rm -f arch/arm64/boot/dtb.img; false)
