library verilog;
use verilog.vl_types.all;
entity Dec4to16 is
    port(
        w               : in     vl_logic_vector(3 downto 0);
        En              : in     vl_logic;
        y               : out    vl_logic_vector(15 downto 0)
    );
end Dec4to16;
