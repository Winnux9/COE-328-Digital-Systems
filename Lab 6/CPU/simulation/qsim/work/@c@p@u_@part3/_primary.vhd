library verilog;
use verilog.vl_types.all;
entity CPU_Part3 is
    port(
        Result          : out    vl_logic_vector(1 to 7);
        clk             : in     vl_logic;
        Reset_A         : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        Reset_B         : in     vl_logic;
        B               : in     vl_logic_vector(7 downto 0);
        Enable_Decoder  : in     vl_logic;
        data_in         : in     vl_logic;
        FSM_reset       : in     vl_logic;
        student_id      : out    vl_logic_vector(1 to 7)
    );
end CPU_Part3;
