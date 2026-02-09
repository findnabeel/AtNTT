date
set_host_options -max_cores 4
set compile_seqmap_propagate_constants     true
set compile_seqmap_propagate_high_effort   true
#set compile_seqmap_propagate_constants     false
#set compile_seqmap_propagate_high_effort   false
set compile_enable_register_merging        false
set write_sdc_output_net_resistance        false
set timing_separate_clock_gating_group     true
set verilogout_no_tri tru
set html_log_enable true
set compile_enable_constant_propagation_with_no_boundary_opt true

set_dp_smartgen_options -optimize_for speed

set design       [getenv "DESIGN"]
set numbits      [getenv "NBITS"]
set clkname      [getenv "CLKNAME"]
set clkperiod    [getenv "CLK_PERIOD"]
set target_lib   [getenv "SYNTH_LIBRARY"]
set tech         [getenv "TECH"]
set constopt     [getenv "CONSTOPT"]
if {$constopt == 1} {
 set mod   [getenv "MOD"]
 set md    [getenv "MD"]
# set kval  [getenv "KVAL"]
 set kvalh [getenv "KVALH"]
 set kvamd [getenv "KVAMD"]
 set twval [getenv "TWVAL"]
}

if {$constopt == 1} {
set work_dir     ${design}_${numbits}_synth_${tech}_${clkperiod}_ns_${mod}
} else {
set work_dir     ${design}_${numbits}_synth_${tech}_${clkperiod}_ns
}

#if {[file exist $work_dir]} {
#sh rm -rf $work_dir
#}

sh mkdir -p $work_dir/reports
sh mkdir -p $work_dir/netlist

set search_path [concat * /opt/programs/synopsys/dc/2019.03-SP3/syn/P-2019.03-SP3/dw/dw02/lib/dw02  $search_path]

sh rm -rf ./$work_dir/work
define_design_lib WORK -path ./$work_dir/work

  set_svf $design.svf

  set synthetic_library dw_foundation.sldb
  set target_library $target_lib

  set link_library $target_lib
  set link_library [concat $synthetic_library $link_library]
  #source -echo -verbose ../../../../../memlib/link_mem.tcl

if {[file exist ./set_design.tcl]} {
  source ./set_design.tcl
} else {
  source -echo -verbose ./analyze_bfly.tcl
}
if {$constopt == 1} {
 elaborate $design -param "NBITS => $numbits, MOD => $mod, MD => $md, KVALH => $kvalh, KVAMD => $kvamd"
 #elaborate $design -param "NBITS => $numbits, MOD => $mod, MD => $md, KVALH => $kvalh, KVAMD => $kvamd, TW => $twval"
} else {
 elaborate $design -param "NBITS => $numbits"
}

analyze_datapath_extraction
date
 

link
#set_dont_use  [get_lib_cells tcbn28hpcplusbwp30p140ssg0p81v125c_ccs/*]
#set_attribute [get_lib_cells tcbn28hpcplusbwp30p140ssg0p81v125c_ccs/ND2D3BWP30P140]    dont_use false
#set_attribute [get_lib_cells tcbn28hpcplusbwp30p140ssg0p81v125c_ccs/NR2D3BWP30P140]    dont_use false
#set_attribute [get_lib_cells tcbn28hpcplusbwp30p140ssg0p81v125c_ccs/INVD3BWP30P140]    dont_use false
#set_attribute [get_lib_cells tcbn28hpcplusbwp30p140ssg0p81v125c_ccs/BUFFD3BWP30P140]   dont_use false
#set_attribute [get_lib_cells tcbn28hpcplusbwp30p140ssg0p81v125c_ccs/DFCNQD4BWP30P140]  dont_use false

  #set_wire_load_model -name Medium
  set_max_area 0
  set_clock_gating_style -sequential_cell latch -positive_edge_logic {nand} -negative_edge_logic {nor} -minimum_bitwidth 5 -max_fanout 64


  source -echo -verbose ./constraints.tcl


  group_path -name output_group -to   [all_outputs]
  group_path -name input_group  -from [all_inputs]

#set_critical_range $clkperiod top
date
mem -all -verbose
#ungroup -all -flatten
date
mem -all -verbose
  #compile_ultra -no_autoungroup -no_seq_output_inversion -no_boundary_optimization -gate_clock -area_high_effort_script
  #compile_ultra -no_autoungroup -no_seq_output_inversion -area_high_effort_script
  #compile_ultra -no_autoungroup -no_seq_output_inversion -no_boundary_optimization  -area_high_effort_script
  #compile_ultra -no_autoungroup -no_seq_output_inversion -area_high_effort_script -gate_clock
  compile_ultra -no_autoungroup -no_seq_output_inversion -area_high_effort_script
report_area
date
mem -all -verbose
  optimize_netlist -area
report_area
date
mem -all -verbose
  #compile_ultra -no_autoungroup -no_seq_output_inversion -incremental
  #compile_ultra -no_autoungroup -no_seq_output_inversion -no_boundary_optimization -incremental
  compile_ultra -no_autoungroup -no_seq_output_inversion  -incremental
date
mem -all -verbose

   change_names -hier -rule verilog

   #write_file -hierarchy -format verilog -output "$work_dir/netlist/${design}_NBITS${numbits}_MOD${mod}_MD${md}_KVALH${kvalh}_KVAMD${kvamd}_TW${twval}.v"
   write_file -hierarchy -format verilog -output "$work_dir/netlist/${design}.v"

   #report_qor     > ./$work_dir/reports/report_qor_NBITS${numbits}_MOD${mod}_MD${md}_KVALH${kvalh}_KVAMD${kvamd}._TW${twval}.rpt
   report_qor     > ./$work_dir/reports/report_qor.rpt
   write_sdc "$work_dir/netlist/$design.sdc"


date
#exit
