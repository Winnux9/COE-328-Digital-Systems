library verilog;
use verilog.vl_types.all;
entity muxModified is
    port(
        f               : out    vl_logic;
        W2              : in     vl_logic;
        W3              : in     vl_logic;
        S0              : in     vl_logic;
        S1              : in     vl_logic;
        W0              : in     vl_logic;
        W1              : in     vl_logic
    );
end muxModified;
