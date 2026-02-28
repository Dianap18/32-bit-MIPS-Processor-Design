----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/31/2025 06:18:11 PM
-- Design Name: 
-- Module Name: ID - Behavioral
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

entity ID is
    Port( CLK : in STD_LOGIC;
          en: in STD_LOGIC;
          RegWrite: in STD_LOGIC;
          Instr: in STD_LOGIC_VECTOR(25 downto 0);
          RegDst: in STD_LOGIC;
          ExtOp: in STD_LOGIC;
          WD: in STD_LOGIC_VECTOR(31downto 0);
          RD1: out STD_LOGIC_VECTOR(31 downto 0);
          RD2: out STD_LOGIC_VECTOR(31 downto 0);
          Ext_Imm: out STD_LOGIC_VECTOR(31 downto 0);
          func: out STD_LOGIC_VECTOR(5 downto 0);
          sa: out STD_LOGIC_VECTOR(4 downto 0));
end ID;

architecture Behavioral of ID is

type reg_array is array(0 to 31) of STD_LOGIC_VECTOR(31 downto 0);
signal reg_file: reg_array := (X"00000000", 
                               others => X"00000000");
                               
signal WriteAddress: STD_LOGIC_VECTOR(4 downto 0);

begin

with RegDst select 
    WriteAddress <= Instr(15 downto 11) when '1', 
                    Instr(20 downto 16) when '0';
                    
process(clk)
begin 
    if rising_edge(clk) then 
        if en = '1'and RegWrite = '1' then 
            reg_file(conv_integer(WriteAddress)) <= WD;
        end if;
    end if;
end process;
     

process(clk, ExtOp)
begin
    if ExtOp = '0' then
        Ext_Imm(15 downto 0) <= Instr(15 downto 0);
        Ext_Imm(31 downto 16) <= (others => '0');
    else
        Ext_Imm(15 downto 0) <= Instr(15 downto 0);
        Ext_Imm(31 downto 16) <= (others => Instr(15));
    end if;
end process;


RD1 <= reg_file(conv_integer(Instr(25 downto 21)));
RD2 <= reg_file(conv_integer(Instr(20 downto 16)));

func <= Instr(5 downto 0);
sa <= Instr(10 downto 6);

end Behavioral;
