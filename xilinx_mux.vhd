----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    23:08:02 09/19/2025 
-- Design Name: 
-- Module Name:    xilinx_mux - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity xilinx_mux is
    Port ( i : in  STD_LOGIC_VECTOR (3 downto 0);
           sel : in  STD_LOGIC_VECTOR (1 downto 0);
           zout : out  STD_LOGIC);
end xilinx_mux;

architecture Behavioral of xilinx_mux is

begin
	process(i, sel)
	begin
	  case sel is
			when "00" => zout <= i(0);  -- Se sel = 00, seleciona o bit i(0)
			when "01" => zout <= i(1);  -- Se sel = 01, seleciona o bit i(1)
			when "10" => zout <= i(2);  -- Se sel = 10, seleciona o bit i(2)
			when "11" => zout <= i(3);  -- Se sel = 11, seleciona o bit i(3)
			when others => zout <= '0'; -- Caso padrão
	  end case;
 end process;
end Behavioral;

