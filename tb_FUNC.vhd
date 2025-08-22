LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY tb_FUNC IS
END tb_FUNC;
 
ARCHITECTURE behavior OF tb_FUNC IS 
   COMPONENT FUNC_Behavioral 
     PORT(KEY1,KEY2,KEY3,KEY4: IN  std_logic; LED1: OUT  std_logic);
   END COMPONENT;
   --Inputs
   signal tb_KEY1 : std_logic := '1';
   signal tb_KEY2 : std_logic := '1';
   signal tb_KEY3 : std_logic := '1';
	signal tb_KEY4 : std_logic := '0';
 	--Outputs
   signal tb_LED1 : std_logic;
BEGIN
	uut: FUNC_Behavioral PORT MAP (tb_KEY1,tb_KEY2,tb_KEY3,tb_KEY4,tb_LED1);
END;