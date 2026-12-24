LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity FSM IS
	port (data_in, clk, reset : in std_logic ;
				student_id : out std_logic_vector(3 downto 0);
			current_state : out std_logic_vector(3 downto 0));
end FSM ;

architecture fsm of FSM is
	type state_type is (s0, s1, s2, s3, s4, s5, s6, s7);
	signal yfsm : state_type ;
begin

	process ( clk, reset )
	begin
		if (reset = '1' AND data_in = '1') then
			yfsm <= s7 ;
		elsif reset = '1' then
			yfsm <= s1 ;
			
		elsif (clk'EVENT AND clk = '1' AND data_in = '1') then
			case yfsm is
				when s1 =>
					if data_in = '1' then
						yfsm <= s2 ;
					end if ;
				when s2 =>
					if data_in = '1' then
						yfsm <= s3 ;
					end if ;
				when s3 =>
					if data_in = '1' then
						yfsm <= s4 ;
					end if ;
				when s4 =>
					if data_in = '1' then
						yfsm <= s5 ;
					end if ;
				when s5 =>
					if data_in = '1' then
						yfsm <= s6 ;
					end if ;
				when s6 =>
					if data_in = '1' then
						yfsm <= s7 ;
					end if ;
				when s7 =>
					if data_in = '1' then
						yfsm <= s0 ;
					end if ;
				when s0 =>
					if data_in = '1' then
						yfsm <= s1 ;
					end if ;
			end case ;
		
		elsif (clk'EVENT AND clk = '1') then
			case yfsm is
				when s0 =>
					if data_in = '0' then
						yfsm <= s1;
					end if ;
				when s1 =>
					if data_in = '0' then
						yfsm <= s2 ;
					end if ;
				when s2 =>
					if data_in = '0' then
						yfsm <= s3 ;
					end if ;
				when s3 =>
					if data_in = '0' then
						yfsm <= s4 ;
					end if ;
				when s4 =>
					if data_in = '0' then
						yfsm <= s5 ;
					end if ;
				when s5 =>
					if data_in = '0' then
						yfsm <= s6 ;
					end if ;
				when s6 =>
					if data_in = '0' then
						yfsm <= s7 ;
					end if ;
				when s7 =>
					if data_in = '0' then
						yfsm <= s0 ;
					end if ;
			end case ;
		end if ;
	end process ;
	process ( yfsm )
	begin
		case yfsm is
			when s0 => 
				if data_in = '1' then
					current_state <= "0001" ;
				else
					current_state <= "0000" ;
				end if;
					student_id <= "0000" ; -- d2
			when s1 => 
				if data_in = '1' then
					current_state <= "0010" ;
				else
					current_state <= "0001" ;
				end if;
					student_id <= "0001" ; -- d3
			when s2 => 
				if data_in = '1' then
					current_state <= "0011" ;
				else
					current_state <= "0010" ;
				end if;
					student_id <= "0010" ; -- d4
			when s3 => 
				if data_in = '1' then
					current_state <= "0100" ;
				else
					current_state <= "0011" ;
				end if;
					student_id <= "0010" ; -- d5
			when s4 => 
				if data_in = '1' then
					current_state <= "0101" ;
				else
					current_state <= "0100" ;
				end if;
					student_id <= "0100" ; -- d6
			when s5 => 
				if data_in = '1' then
					current_state <= "0110" ;
				else
					current_state <= "0101" ;
				end if;
					student_id <= "0111" ; -- d7
			when s6 => 
				if data_in = '1' then
					current_state <= "0111" ;
				else
					current_state <= "0110" ;
				end if;
					student_id <= "0101" ; -- d8
			when s7 => 
				if data_in = '1' then
					current_state <= "0000" ;
				else
					current_state <= "0111" ;
				end if;
					student_id <= "0011" ; -- d9
		end case ; -- d1 d2 d3 d4 d5 d6 d7 d8 d9
	end process ; --  5	0 	1 	2 	2 	4 	7 	5 	3
end fsm ; -- states: s0 s1 s2 s3 s4 s5 s6 s7
