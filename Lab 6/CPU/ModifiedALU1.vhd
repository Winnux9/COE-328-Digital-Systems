LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ModifiedALU1 is
	port (	clk : in std_logic ;
				A, B: in std_logic_vector(7 downto 0);
			opcode : in std_logic_vector(15 downto 0);
		R1, R2: out std_logic_vector(3 downto 0);
				neg : out std_logic );
end ModifiedALU1 ;

architecture calculation of ModifiedALU1 is
SIGNAL Reg1, Reg2, Result : STD_LOGIC_VECTOR(7 DOWNTO 0) ;
begin
	Reg1 <= A;
	Reg2 <= B;
	process ( clk, opcode )
	begin
		if (clk'EVENT AND clk = '1') then
			case opcode is
				when "0000000000000001" =>
					Result <= std_logic_vector(shift_right(signed(Reg1), 2));
					neg <= '0';
				when "0000000000000010" =>
					if (Reg2 > Reg1) then
						Result <= (Reg2 - Reg1) + "0100";
						neg <= '1';
					else
						Result <= (Reg1 - Reg2) + "0100";
						neg <= '0';
					end if;
				when "0000000000000100" =>
					if (Reg2 > Reg1) then
						Result <= Reg2;
						neg <= '0';
					elsif (Reg1 > Reg2) then
						Result <= Reg1;
						neg <= '0';
					end if;
				when "0000000000001000" =>
					Result(7) <= Reg2(3);
					Result(6) <= Reg2(2);
					Result(5) <= Reg2(1);
					Result(4) <= Reg2(0);
					Result(3) <= Reg1(3);
					Result(2) <= Reg1(2);
					Result(1) <= Reg1(1);
					Result(0) <= Reg1(0);
					neg <= '0';
				when "0000000000010000" =>
					Result <= (Reg1 + "0001");
					neg <= '0';
				when "0000000000100000" =>
					Result <= (Reg1 AND Reg2);
					neg <= '0';
				when "0000000001000000" =>
					Result(7) <= NOT (Reg1(7));
					Result(6) <= NOT (Reg1(6));
					Result(5) <= NOT (Reg1(5));
					Result(4) <= NOT (Reg1(4));
					Result(3) <= Reg1(3);
					Result(2) <= Reg1(2);
					Result(1) <= Reg1(1);
					Result(0) <= Reg1(0);
					neg <= '0';
				when "0000000010000000" =>
					Result <= std_logic_vector(rotate_left(signed(Reg2), 3));
					neg <= '0';
				when others =>
					Result <= "--------";
			end case ;
		end if ;
	end process ;
R1 <= Result(3 downto 0);
R2 <= Result(7 downto 4);
end calculation ;
