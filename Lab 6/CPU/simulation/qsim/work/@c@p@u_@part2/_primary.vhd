library verilog;
use verilog.vl_types.all;
entity CPU_Part2 is
    port(
        R_first_four    : out    vl_logic_vector(1 to 7);
        clk             : in     vl_logic;
        Reset_A         : in     vl_logic;
        A               : in     vl_logic_vector(7 downto 0);
        Reset_B         : in     vl_logic;
        B               : in     vl_logic_vector(7 downto 0);
        Enable_Decoder  : in     vl_logic;
        data_in         : in     vl_logic;
        FSM_reset       : in     vl_logic;
        R_last_four     : out    vl_logic_vector(1 to 7);
        S               : out    vl_logic_vector(1 to 7);
        Sign            : out    vl_logic_vector(1 to 7);
        student_id      : out    vl_logic_vector(1 to 7)
    );
end CPU_Part2;
