library verilog;
use verilog.vl_types.all;
entity muxModified_vlg_sample_tst is
    port(
        S0              : in     vl_logic;
        S1              : in     vl_logic;
        W0              : in     vl_logic;
        W1              : in     vl_logic;
        W2              : in     vl_logic;
        W3              : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end muxModified_vlg_sample_tst;
