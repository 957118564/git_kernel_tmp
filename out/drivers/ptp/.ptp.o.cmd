cmd_drivers/ptp/ptp.o :=  rm -f drivers/ptp/ptp.o; llvm-ar rcSTPD drivers/ptp/ptp.o drivers/ptp/ptp_clock.o drivers/ptp/ptp_chardev.o drivers/ptp/ptp_sysfs.o 
