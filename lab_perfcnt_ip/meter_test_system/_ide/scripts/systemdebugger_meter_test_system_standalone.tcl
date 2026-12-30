# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\thietkehtn\lab_perfcnt_ip\meter_test_system\_ide\scripts\systemdebugger_meter_test_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\thietkehtn\lab_perfcnt_ip\meter_test_system\_ide\scripts\systemdebugger_meter_test_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -filter {jtag_cable_name =~ "Digilent Arty 210319A27898A" && level==0 && jtag_device_ctx=="jsn-Arty-210319A27898A-0362d093-0"}
fpga -file C:/thietkehtn/lab_perfcnt_ip/meter_test/_ide/bitstream/design_1_wrapper_100MHz.bit
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
loadhw -hw C:/thietkehtn/lab_perfcnt_ip/meter100/export/meter100/hw/design_1_wrapper_100MHz.xsa -regs
configparams mdm-detect-bscan-mask 2
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
rst -system
after 3000
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
dow C:/thietkehtn/lab_perfcnt_ip/meter_test/Debug/meter_test.elf
targets -set -nocase -filter {name =~ "*microblaze*#0" && bscan=="USER2" }
con
