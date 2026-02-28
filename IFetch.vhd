----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/24/2025 06:40:36 PM
-- Design Name: 
-- Module Name: IFetch - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity IFetch is
    Port ( CLK : in STD_LOGIC;
           EN : in STD_LOGIC;
           RST : in STD_LOGIC;
           BranchAdress : in STD_LOGIC_VECTOR (31 downto 0);
           JumpAdress : in STD_LOGIC_VECTOR (31 downto 0);
           Jump : in STD_LOGIC;
           PCSrc : in STD_LOGIC;
           Instruction : out STD_LOGIC_VECTOR (31 downto 0);
           PCp4 : out STD_LOGIC_VECTOR (31 downto 0));
end IFetch;

architecture Behavioral of IFetch is

signal pc_out : STD_LOGIC_VECTOR (31 DOWNTO 0);
signal sum_out : STD_LOGIC_VECTOR (31 downto 0);
signal mux1_out : STD_LOGIC_VECTOR (31 downto 0);
signal mux2_out : STD_LOGIC_VECTOR (31 downto 0);


type tROM is array (0 to 255) of STD_LOGIC_VECTOR(31 downto 0);
signal ROM: tROM := (
B"001000_00000_00101_00000000_00000000",  -- addi $5, $0, 0      | 0x20050000
B"001000_00000_00001_00000000_00001010",  -- addi $1, $0, 10     | 0x2001000A
B"001000_00000_00011_00000000_00000000",  -- addi $3, $0, 0      | 0x20030000
B"001000_00000_00100_00000000_01100100",  -- addi $4, $0, 100    | 0x2004064

B"000100_00101_00001_00000000_00001100",  -- beq $5, $1, calc_dif | 0x10A1000C

B"100011_00101_00110_00000000_00000000",  -- lw $6, 0($5)        | 0x8CA60000
B"001100_00110_00111_00000000_00000001",  -- andi $7, $6, 1      | 0x30C70001
B"000100_00111_00000_00000000_00000010",  -- beq $7, $0, check_min | 0x10E00002

B"101010_00011_00110_01000_00000_000000",  -- slt $8, $3, $6     | 0x0066082A
B"000100_01000_00000_00000000_00000010",  -- beq $8, $0, skip_max | 0x11000002
B"000000_00000_00110_00011_00000_100000",  -- add $3, $0, $6     | 0x00061820

B"000010_00000000_00000000_0000001110",      -- j next             | 0x0800000E

B"101010_00110_00100_01001_00000_000000",  -- slt $9, $6, $4     | 0x00C4902A
B"000100_01001_00000_00000000_00000010",  -- beq $9, $0, next    | 0x11200002
B"000000_00000_00110_00100_00000_100000",  -- add $4, $0, $6     | 0x00062020

B"001000_00101_00101_00000000_00000001",  -- addi $5, $5, 1      | 0x20A50001
B"000010_00000000_00000000_0000001001",      -- j loop             | 0x08000009

B"000000_00011_00100_01010_00000_100010",  -- sub $10, $3, $4    | 0x00645022
B"101011_00000_01010_00000000_00101000",  -- sw $10, 40($0)      | 0xAC0A0028

others => X"00000000"
);

begin


process(clk, rst)
begin
    if rising_edge(clk) then 
        if RST = '1' then
            pc_out <= X"00000000";
        end if;
        if EN = '1'then 
            pc_out <= mux2_out;
        end if;
    end if;
end process;
   
sum_out <= pc_out + 1;

Instruction <= ROM(conv_integer(pc_out));

PCp4 <= sum_out;

mux1_out <= BranchAdress when PCSrc = '1' else sum_out;
mux2_out <= JumpAdress when Jump = '1' else mux1_out;
      

end Behavioral;
