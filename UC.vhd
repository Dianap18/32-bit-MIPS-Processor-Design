----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/06/2025 05:48:39 PM
-- Design Name: 
-- Module Name: UC - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity UC is
    Port(
    Instruction: in STD_LOGIC_VECTOR(5 downto 0);
    RegDst: out STD_LOGIC;
    ExtOp: out STD_LOGIC;
    ALUSrc: out STD_LOGIC;
    Branch: out STD_LOGIC;
    Jump: out STD_LOGIC;
    AluOp: out STD_LOGIC_VECTOR(2 downto 0);
    MemWrite: out STD_LOGIC;
    MemtoReg: out STD_LOGIC;
    RegWrite: out STD_LOGIC);
end UC;

architecture Behavioral of UC is
begin
process(Instruction)
    variable varRegDst : STD_LOGIC := '0';
    variable varExtOp : STD_LOGIC := '0';
    variable varALUSrc : STD_LOGIC := '0';
    variable varBranch : STD_LOGIC := '0';
    variable varJump : STD_LOGIC := '0';
    variable varMemWrite : STD_LOGIC := '0';
    variable varMemtoReg : STD_LOGIC := '0';
    variable varALUOp : STD_LOGIC_VECTOR(2 downto 0) := "000";
    variable varRegWrite : STD_LOGIC := '0';
    begin
        varRegDst := '0';
        varExtOp := '0';
        varALUSrc := '0';
        varBranch := '0';
        varJump := '0';
        varMemWrite := '0';
        varMemtoReg := '0';
        varALUOp := "000";
        varRegWrite := '0';
        
        case Instruction(5 downto 0) is
            -- tip R
            when "000000" =>
                varRegDst := '1';
                varRegWrite := '1';
                varALUOp := "000";

            -- tip I
            when "001000" => -- addi
                varALUSrc := '1';
                varExtOp := '1';
                varRegWrite := '1';
                varALUOp := "001";
            when "001100" => -- andi
                varALUSrc := '1';
                varRegWrite := '1';
                varALUOp := "010";
            when "001101" => -- ori
                varALUSrc := '1';
                varRegWrite := '1';
                varALUOp := "011";
            when "100011" => -- lw
                varALUSrc := '1';
                varExtOp := '1';
                varRegWrite := '1';
                varMemtoReg := '1';
                varALUOp := "001";
            when "101011" => -- sw
                varALUSrc := '1';
                varExtOp := '1';
                varMemWrite := '1';
                varALUOp := "001";

            -- Salt
            when "000100" => -- beq
                varBranch := '1';
                varALUOp := "100";
                varExtOp := '1';
            when "000010" => -- j
                varJump := '1';

            when others =>
                varRegDst := 'X';
                varExtOp := 'X';
                varALUSrc := 'X';
                varBranch := 'X';
                varJump := 'X';
                varMemWrite := 'X';
                varMemtoReg := 'X';
                varALUOp := "XXX";
                varRegWrite := 'X';
        end case;
        RegDst <= varRegDst;
        ExtOp <= varExtOp;
        ALUSrc <= varALUSrc;
        Branch <= varBranch;
        Jump <= varJump;
        MemWrite <= varMemWrite;
        MemtoReg <= varMemtoReg;
        RegWrite <= varRegWrite;
        AluOp <= varAluOp;
        
    end process;
end Behavioral;
