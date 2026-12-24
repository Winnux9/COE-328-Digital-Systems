LIBRARY ieee ;
USE ieee.std_logic_1164.all ;

ENTITY sseg IS
	PORT ( bcd : IN STD_LOGIC_VECTOR(3 DOWNTO 0) ;
			STATE : IN STD_LOGIC_VECTOR(2 DOWNTO 0) ;
			leds1 : OUT STD_LOGIC_VECTOR(1 TO 7);
			leds2 : OUT STD_LOGIC_VECTOR(1 TO 7));
END sseg ;

ARCHITECTURE Behavior OF sseg IS
BEGIN
	PROCESS (bcd)
	BEGIN
		CASE bcd IS					----abcdefg
			WHEN "0000" => leds1 <= "0000001" ;
			WHEN "0001" => leds1 <= "1001111" ;
			WHEN "0010" => leds1 <= "0010010" ;
			WHEN "0011" => leds1 <= "0000110" ;
			WHEN "0100" => leds1 <= "1001100" ;
			WHEN "0101" => leds1 <= "0100100" ;
			WHEN "0110" => leds1 <= "0100000" ;
			WHEN "0111" => leds1 <= "0001111" ;
			WHEN "1000" => leds1 <= "0000000" ;
			WHEN "1001" => leds1 <= "0000100" ;
			WHEN "1010" => leds1 <= "0001000" ;
			WHEN "1011" => leds1 <= "1100000" ;
			WHEN "1100" => leds1 <= "0110001" ;
			WHEN "1101" => leds1 <= "1000010" ;
			WHEN "1110" => leds1 <= "0110000" ;
			WHEN "1111" => leds1 <= "0111000" ;
			WHEN OTHERS => leds1 <= "1111111" ;
		END CASE ;
		
	CASE (STATE) IS
	WHEN "000" => leds2 <= "0000001" ;
	WHEN "001" => leds2 <= "1001111" ;
	WHEN "010" => leds2 <= "0010010" ;
	WHEN "011" => leds2 <= "0000110" ;
	WHEN "100" => leds2 <= "1001100" ;
	WHEN "101" => leds2 <= "0100100" ;
	WHEN "110" => leds2 <= "0100000" ;
	WHEN "111" => leds2 <= "0001111" ;
	WHEN OTHERS => leds2 <= "1111111";
	END CASE ;
	
END PROCESS ;
END Behavior ;
