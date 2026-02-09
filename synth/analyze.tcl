#analyze -library $work_dir/work -format sverilog  ../rtl/butterfly.v
#analyze -library $work_dir/work -format sverilog  ../rtl/nom_mul.v
#analyze -library $work_dir/work -format sverilog  ../rtl/barrett_red_opt.v
#analyze -library $work_dir/work -format sverilog  ../rtl/mod_mul_opt.v
#analyze -library $work_dir/work -format sverilog  ../rtl/bfly_wrap.v
#analyze -library $work_dir/work -format sverilog  ../rtl_K/bfly_const_stage0.sv

#analyze -library $work_dir/work -format sverilog  ../rtl_K/bfly_const.sv
#analyze -library $work_dir/work -format sverilog  ../rtl_K/bfly_wrap_const.sv

#analyze -library $work_dir/work -format sverilog  ../rtl_K_orig/bfly_const.sv
#analyze -library $work_dir/work -format sverilog  ../rtl_K_orig/bfly_wrap_const.sv

#analyze -library $work_dir/work -format sverilog ../rtl_orig/bfly_wrap_const.sv
#analyze -library $work_dir/work -format sverilog ../rtl_orig/bfly_const_stage0.sv
#analyze -library $work_dir/work -format sverilog ../rtl_orig/bfly_const.sv

#analyze -library $work_dir/work -format sverilog ../rtl_D/bfly_wrap_const.sv
#analyze -library $work_dir/work -format sverilog ../rtl_D/bfly_const_stage0.sv
#analyze -library $work_dir/work -format sverilog ../rtl_D/bfly_const.sv

analyze -library $work_dir/work -format sverilog ../rtl_D_mod/bfly_const_intt.sv
analyze -library $work_dir/work -format sverilog ../rtl_D_mod/bfly_wrap_const_intt.sv
analyze -library $work_dir/work -format sverilog ../rtl_D_mod/bfly_wrap_intt_const.sv
analyze -library $work_dir/work -format sverilog ../rtl_D_mod/bfly_const_intt_stage0.sv

#analyze -library $work_dir/work -format sverilog ../rtl_K/bfly_const_intt.sv
#analyze -library $work_dir/work -format sverilog ../rtl_K/bfly_wrap_const_intt.sv
#analyze -library $work_dir/work -format sverilog ../rtl_K/bfly_wrap_intt_const.sv
#analyze -library $work_dir/work -format sverilog ../rtl_K/bfly_const_intt_stage0.sv
