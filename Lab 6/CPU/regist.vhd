LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity regist IS
	port(		D : in std_logic_vector(7 downto 0); -- 8-bit input
	  res, clk : in std_logic ;
				Q : out std_logic_vector(7 downto 0)); -- 8-bit output
end regist;

architecture behavior of regist is
begin
	process (res, clk)
	begin
		if res = '0' then
			Q <= "11111111" ;
			--Q <= "00000000" ;
		else
		--if (clk'EVENT AND clk = '1') then
			Q <= D ;
		end if ;
	end process ;
end behavior ;
