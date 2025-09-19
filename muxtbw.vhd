--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   23:18:44 09/19/2025
-- Design Name:   
-- Module Name:   /home/ise/xilinx_mux/muxtbw.vhd
-- Project Name:  xilinx_mux
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: xilinx_mux
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY muxtbw IS
END muxtbw;
 
ARCHITECTURE behavior OF muxtbw IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT xilinx_mux
    PORT(
         i : IN  std_logic_vector(3 downto 0);
         sel : IN  std_logic_vector(1 downto 0);
         zout : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal i : std_logic_vector(3 downto 0) := (others => '0');
   signal sel : std_logic_vector(1 downto 0) := (others => '0');

 	--Outputs
   signal zout : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: xilinx_mux PORT MAP (
          i => i,
          sel => sel,
          zout => zout
        );


   -- Processo para gerar estímulos
    stim_proc: process
    begin
        -- Teste 1: sel = "00" → i(0)
        i <= "0101"; sel <= "00"; wait for 10 ns;

        -- Teste 2: sel = "01" → i(1)
        i <= "0101"; sel <= "01"; wait for 10 ns;
		  
		  -- Teste 3: sel = "10" → i(2)
        i <= "0101"; sel <= "10"; wait for 10 ns;

        -- Teste 4: sel = "11" → i(3)
        i <= "0101"; sel <= "11"; wait for 10 ns;

        -- Encerrar a simulação
		wait;
   end process;

END;
