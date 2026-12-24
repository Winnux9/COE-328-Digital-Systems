LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ModifiedALU2 is
	port (	clk : in std_logic ;
				A, B: in std_logic_vector(7 downto 0);
			opcode : in std_logic_vector(15 downto 0);
		student_id: in std_logic_vector(3 downto 0);
			Result : out std_logic_vector(3 downto 0));
end ModifiedALU2 ;

architecture calculation of ModifiedALU2 is
begin
	process ( clk, opcode )
		variable res : std_logic;
	begin
		--if (clk'EVENT AND clk = '1') then
			case opcode is
				when "0000000000000001" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000000000010" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000000000100" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000000001000" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000000010000" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000000100000" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000001000000" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when "0000000010000000" =>
					res := student_id(3) xor student_id(2) xor student_id(1) xor student_id(0);

						if (res <= '0') then
							Result <= "0001";
						else
							Result <= "0000";
						end if;
				when others =>
					Result <= "----";
			end case ;
		--end if ;
	end process ;
end calculation ;
