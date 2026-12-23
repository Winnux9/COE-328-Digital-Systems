LIBRARY ieee ;
USE ieee.std_logic_1164.all ;

ENTITY sseg1 IS
	PORT ( bcd : IN STD_LOGIC_VECTOR(3 DOWNTO 0) ;
			leds1 : OUT STD_LOGIC_VECTOR(1 TO 7) ;
			leds2 : OUT STD_LOGIC_VECTOR(1 TO 7);
			sign : IN STD_LOGIC) ;
END sseg1 ;

ARCHITECTURE Behavior OF sseg1 IS
BEGIN
	PROCESS (bcd,sign)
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
		
	CASE (sign) IS
	WHEN '1' => leds2 <= "1111110";
	WHEN OTHERS => leds2 <= "1111111";
	END CASE ;
	
END PROCESS ;
END Behavior ;
