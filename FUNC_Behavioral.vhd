--Copyright 2025 Andrey S. Ionisyan (anserion@gmail.com)
--Licensed under the Apache License, Version 2.0 (the "License");
--you may not use this file except in compliance with the License.
--You may obtain a copy of the License at
--    http://www.apache.org/licenses/LICENSE-2.0
--Unless required by applicable law or agreed to in writing, software
--distributed under the License is distributed on an "AS IS" BASIS,
--WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
--See the License for the specific language governing permissions and
--limitations under the License.
------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FUNC_Behavioral is
    Port (KEY1,KEY2,KEY3,KEY4: in  STD_LOGIC; LED1 : out  STD_LOGIC);
end FUNC_Behavioral;

architecture Behavioral of FUNC_Behavioral is
signal selector: std_logic_vector(3 downto 0);
begin
selector <= KEY4&KEY3&KEY2&KEY1;
WITH selector SELECT LED1 <=
    '0' WHEN "0000",	 '0' WHEN "0001",
	 '1' WHEN "0010",	 '0' WHEN "0011",
	 '1' WHEN "0100",	 '0' WHEN "0101",
	 '0' WHEN "0110",	 '1' WHEN "0111",
	 '0' WHEN "1000",	 '1' WHEN "1001",
	 '0' WHEN "1010",	 '0' WHEN "1011",
	 '1' WHEN "1100",	 '0' WHEN "1101",
	 '0' WHEN "1110",  '1' WHEN "1111",
	 '0' WHEN OTHERS;
end Behavioral;
