analyze -library $work_dir/work -format sverilog  ../rtl_ndef/butterfly.v
analyze -library $work_dir/work -format sverilog  ../rtl_ndef/nom_mul.v
analyze -library $work_dir/work -format sverilog  ../rtl_ndef/barrett_red_opt.v
analyze -library $work_dir/work -format sverilog  ../rtl_ndef/mod_mul_opt.v
analyze -library $work_dir/work -format sverilog  ../rtl_ndef/bfly_wrap.v
analyze -library $work_dir/work -format sverilog  ./bfly_const.v
analyze -library $work_dir/work -format sverilog  ./bfly_wrap_const.v
