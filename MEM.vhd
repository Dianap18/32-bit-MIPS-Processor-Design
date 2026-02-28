----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/07/2025 07:12:51 PM
-- Design Name: 
-- Module Name: MEM - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MEM is
    Port(clk: in STD_LOGIC;
         en: in STD_LOGIC;
         ALUResIn: in STD_LOGIC_VECTOR(31 downto 0);
         RD2: in STD_LOGIC_VECTOR(31 downto 0);
         MemWrite: in STD_LOGIC;
         MemData: out STD_LOGIC_VECTOR(31 downto 0);
         ALUResOut: out STD_LOGIC_VECTOR(31 downto 0));
end MEM;

architecture Behavioral of MEM is

type ram_array is array (0 to 63) of std_logic_vector(31 downto 0);
    signal RAM: ram_array := (
    X"00000001", 
    X"00000002",   
    X"00000011",  
    X"00000004",  
    X"00000012",
    X"00000010",
    X"00000006",
    X"00000009",
    X"00000007",
    X"00000003",
    others => X"00000000"
    );

begin
    process (clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                if MemWrite = '1' then 
                    RAM(conv_integer(ALUResIn)) <= RD2;
                end if;
            end if;
        end if;
    end process;

   MemData <= RAM(conv_integer(ALUResIn));
   ALUResOut <= ALUResIn;

end Behavioral;
