library verilog;
use verilog.vl_types.all;
entity CPU_Part3_vlg_check_tst is
    port(
        Result          : in     vl_logic_vector(1 to 7);
        student_id      : in     vl_logic_vector(1 to 7);
        sampler_rx      : in     vl_logic
    );
end CPU_Part3_vlg_check_tst;
