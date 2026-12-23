LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
USE ieee.std_logic_unsigned.all ; 

ENTITY C IS PORT(
	--S3, S2, S1, S0 : IN STD_LOGIC;
	--L3, L2, L1, L0 : OUT STD_LOGIC
	S : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	L : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)

	); 
END C; 
--
ARCHITECTURE rt1 OF C IS
BEGIN
		L(3) <= '0';
		L(2) <= (S(2) AND S(0)) OR (S(2) AND S(1)) OR ((NOT S(3)) AND (NOT S(2)) AND (NOT S(1)) AND (NOT S(0)));
		L(1) <= S(3) OR ((NOT S(2)) AND S(1) AND S(0)) OR (S(2) AND (NOT S(0)));
		L(0) <= ((NOT S(2)) AND (NOT S(1)) AND (NOT S(0))) OR ((NOT S(3)) AND (NOT S(2)) AND (NOT S(0))) OR (S(2) AND S(1));
END rt1;