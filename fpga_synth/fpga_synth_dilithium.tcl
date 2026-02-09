# =========================================================
# Vivado TCL script for synthesizing bfly_wrap
# =========================================================

# Create or open project
if {[file exists "bfly_wrap.xpr"]} {
    puts "Opening existing project..."
    open_project bfly_wrap.xpr
    close_project  -delete 
    puts "Creating new project..."
    create_project -force bfly_wrap \
        ./bfly_wrap \
        -part xcu50-fsvh2104-2L-e
        #-part xcku5p-ffvb676-2-e
} else {
    puts "Creating new project..."
    create_project -force bfly_wrap \
        ./bfly_wrap \
        -part xcu50-fsvh2104-2L-e
        #-part xcku5p-ffvb676-2-e
}

# =========================================================
# Add design sources and constraints
# =========================================================
add_files -norecurse -scan_for_includes {
     ../rtl_D/bfly_const_stage0.sv
     ../rtl_D/bfly_const.sv
     ../rtl_D/bfly_wrap_const.sv
}

add_files -fileset constrs_1 \
    ./constraints.xdc

# Update compile order (just organizes files, no design open needed)
update_compile_order -fileset sources_1


# =========================================================
# Run synthesis
# =========================================================
#set_property -name {STEPS.SYNTH_DESIGN.ARGS.MORE OPTIONS} -value {-verilog_define "FPGA_RTL=TRUE"} -objects [get_runs synth_1]
#synth_design -top bfly_wrap -part xcku5p-ffvb676-2-e -flatten_hierarchy rebuilt -verilog_define FPGA_RTL=TRUE -verilog_define CONSTOPT=TRUE -verilog_define TWOPT=TRUE
#synth_design -top bfly_wrap_const -part xcku5p-ffvb676-2-e  -verilog_define FPGA_RTL=TRUE
synth_design -top bfly_wrap_const -part xcu50-fsvh2104-2L-e  -verilog_define FPGA_RTL=TRUE
#synth_design -top bfly_wrap_const -part xcku5p-ffvb676-2-e -flatten_hierarchy rebuilt -verilog_define FPGA_RTL=TRUE
#synth_design -top bfly_wrap_const -part xcku5p-ffvb676-2-e -flatten_hierarchy rebuilt
#synth_design -top bfly_wrap -part xcku5p-ffvb676-2-e -flatten_hierarchy rebuilt -verilog_define FPGA_RTL=TRUE
report_utilization -hierarchical -file mod_dilithium_bfly_wrap_utilization.rpt
report_timing_summary -file mod_dilithium_bfly_wrap_timing_summary.rpt
opt_design -propconst -merge_equivalent_drivers

# =========================================================
# Generate reports
# =========================================================
report_utilization -hierarchical -file mod_dilithium_bfly_wrap_utilization_1.rpt
report_timing_summary -file mod_dilithium_bfly_wrap_timing_summary_1.rpt

report_utilization
report_timing_summary
opt_design -directive ExploreArea
report_utilization -hierarchical -file mod_dilithium_bfly_wrap_utilization_2.rpt
report_timing_summary -file mod_dilithium_bfly_wrap_timing_summary_2.rpt
report_utilization
report_timing_summary
puts "â Synthesis completed successfully without DSP usage."

