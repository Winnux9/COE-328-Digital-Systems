LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ALU is
	port (	clk : in std_logic ;
				A, B: in std_logic_vector(7 downto 0);
			opcode : in std_logic_vector(15 downto 0);
		R1, R2: out std_logic_vector(3 downto 0);
				neg : out std_logic );
end ALU ;

architecture calculation of ALU is
SIGNAL Reg1, Reg2, Result : STD_LOGIC_VECTOR(7 DOWNTO 0) ;
begin
	Reg1 <= A;
	Reg2 <= B;
	process ( clk, opcode )
	begin
		if (clk'EVENT AND clk = '1') then
			case opcode is
				when "0000000000000001" =>
					Result <= (Reg1 + Reg2);
					neg <= '0';
				when "0000000000000010" =>
					if (Reg2 > Reg1) then
						Result <= (Reg2 - Reg1);
						neg <= '1';
					else
						Result <= (Reg1 - Reg2);
						neg <= '0';
					end if;
				when "0000000000000100" =>
					Result <= (NOT (Reg1));
					neg <= '0';
				when "0000000000001000" =>
					Result <= (Reg1 NAND Reg2);
					neg <= '0';
				when "0000000000010000" =>
					Result <= (Reg1 NOR Reg2);
					neg <= '0';
				when "0000000000100000" =>
					Result <= (Reg1 AND Reg2);
					neg <= '0';
				when "0000000001000000" =>
					Result <= (Reg1 XOR Reg2);
					neg <= '0';
				when "0000000010000000" =>
					Result <= (Reg1 OR Reg2);
					neg <= '0';
				when others =>
					Result <= "--------";
			end case ;
		end if ;
	end process ;
R1 <= Result(3 downto 0);
R2 <= Result(7 downto 4);
end calculation ;
