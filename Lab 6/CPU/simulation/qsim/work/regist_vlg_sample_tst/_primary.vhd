library verilog;
use verilog.vl_types.all;
entity regist_vlg_sample_tst is
    port(
        clk             : in     vl_logic;
        D               : in     vl_logic_vector(7 downto 0);
        res             : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end regist_vlg_sample_tst;
