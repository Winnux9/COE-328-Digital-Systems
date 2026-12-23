LIBRARY ieee ;
USE ieee.std_logic_1164.all ;

ENTITY sseg IS
	PORT ( bcd : IN STD_LOGIC_VECTOR(3 DOWNTO 0) ;
			leds1 : OUT STD_LOGIC_VECTOR(1 TO 7) ;
			leds2 : OUT STD_LOGIC_VECTOR(1 TO 7);
			sign : IN STD_LOGIC) ;
END sseg ;

ARCHITECTURE Behavior OF sseg IS
BEGIN
	PROCESS (bcd,sign)
	BEGIN
		CASE bcd IS
			WHEN "0000" => leds1 <= "1111110" ;
			WHEN "0001" => leds1 <= "0110000" ;
			WHEN "0010" => leds1 <= "1101101" ;
			WHEN "0011" => leds1 <= "1111001" ;
			WHEN "0100" => leds1 <= "0110011" ;
			WHEN "0101" => leds1 <= "1011011" ;
			WHEN "0110" => leds1 <= "1011111" ;
			WHEN "0111" => leds1 <= "1110000" ;
			WHEN "1000" => leds1 <= "1111111" ;
			WHEN "1001" => leds1 <= "1110011" ;
			WHEN OTHERS => leds1 <= "-------" ;
		END CASE ;
		
	CASE (sign) IS
	WHEN '1' => leds2 <= "0000001";
	WHEN OTHERS => leds2 <= "0000000";
	END CASE ;
	
END PROCESS ;
END Behavior ;
