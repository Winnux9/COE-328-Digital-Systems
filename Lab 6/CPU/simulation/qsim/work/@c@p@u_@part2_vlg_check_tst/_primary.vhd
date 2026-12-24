library verilog;
use verilog.vl_types.all;
entity CPU_Part2_vlg_check_tst is
    port(
        R_first_four    : in     vl_logic_vector(1 to 7);
        R_last_four     : in     vl_logic_vector(1 to 7);
        S               : in     vl_logic_vector(1 to 7);
        Sign            : in     vl_logic_vector(1 to 7);
        student_id      : in     vl_logic_vector(1 to 7);
        sampler_rx      : in     vl_logic
    );
end CPU_Part2_vlg_check_tst;
