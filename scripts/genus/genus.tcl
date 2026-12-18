# Cadence Genus(TM) Synthesis Solution, Version GENUS15.20 - 15.20-p004_1, built Nov 14 2015

# Date: Wed Nov 18 18:35:04 2026
# Host: work-eda (x86_64 w/Linux 2.6.32-431.el6.x86_64) (1*11th Gen Intel(R) Core(TM) i3-1115G4 @ 3.00GHz 6144KB)
# OS:   Red Hat Enterprise Linux Server release 6.5 (Santiago)

set libs_files [list ../libs/lib/max/slow.lib ../libs/lib/min/fast.lib ../libs/lib/pdkIO.lib]
read_lib $libs_files
read_lib $libs_files
read_physical -lef [list ../libs/lef/gsclib045.fixed.lef ../libs/lef/gsclib045.fixed2.lef ../libs/lef/pdkIO.lef]
set rtl_files [list ../rtl/control_unit.v ../rtl/datapath_timer.v ../rtl/dp_night.v ../rtl/dp_normal.v ../rtl/dp_sensor.v ../rtl/light_decoder.v ../rtl/traffic_light_top.v]
read_hdl $rtl_files
elaborate traffic_light_top
read_sdc ../cons/cons.sdc
check_design -unresolved
check_design
set_db / .auto_ungroup none
syn_gen
syn_map
syn_opt
report_area> ../report/area.txt
report_power> ../report/power.txt
report_gate> ../report/gate.txt
report_timing> ../report/timing.txt
report_message> ../report/message.txt
gui_show
write_hdl> ../netlist/moi.v
write_sdc> ../netlist/moi.sdc
