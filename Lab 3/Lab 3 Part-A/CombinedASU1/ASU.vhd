LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
USE ieee.std_logic_unsigned.all ; 

ENTITY ASU IS 
PORT ( Cin : IN STD_LOGIC ; 
		X, Y : IN STD_LOGIC_VECTOR(3 DOWNTO 0) ; 
		S : OUT STD_LOGIC_VECTOR(3 DOWNTO 0) ; 
		sign : OUT STD_LOGIC ; 
		Cout, Overflow : OUT STD_LOGIC ) ; 
END ASU ; 

ARCHITECTURE Behavior OF ASU IS
SIGNAL Sum : STD_LOGIC_VECTOR(4 DOWNTO 0) ; 
BEGIN


PROCESS(X,Y,Cin)
Begin
IF (Cin = '0') THEN
	Sum <= ('0' & X) + ('0' & Y);
S <= Sum(3 DOWNTO 0);
ELSIF (Cin = '1') THEN

	IF (X > Y) THEN
	Sum <= ('0' & X) + ('0' & not Y) + '1';
	S <= Sum (3 DOWNTO 0);
	Cout <= Sum(4) ;
	ELSIF (Y > X) THEN
	Sum <= ('0' & not X) + ('0' & Y) + '1';
	S <= Sum (3 DOWNTO 0);
	Cout <= Sum(4) ;
	
	END IF;

	
	END IF;

	IF (Cin = '0' or X > Y) THEN
	sign <= '0';
	ELSIF(Cin = '1' and Y > X) THEN
	sign <= '1';
	END IF;


Overflow <= Sum(4) XOR X(3) XOR Y(3) XOR Sum(3);
END PROCESS;
END Behavior ;
