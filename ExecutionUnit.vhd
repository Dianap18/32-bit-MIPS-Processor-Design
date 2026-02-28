----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/07/2025 06:22:40 PM
-- Design Name: 
-- Module Name: ExecutionUnit - Behavioral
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
use IEEE.NUMERIC_STD.ALL;


entity ExecutionUnit is
    Port(PCinc: in STD_LOGIC_VECTOR(31 downto 0);
        RD1: in STD_LOGIC_VECTOR (31 downto 0);
        RD2: in STD_LOGIC_VECTOR (31 downto 0);
        Ext_Imm: in STD_LOGIC_VECTOR (31 downto 0);
        func: in STD_LOGIC_VECTOR (5 downto 0);
        sa: in STD_LOGIC_VECTOR(4 downto 0);
        ALUSrc: in STD_LOGIC;
        ALUOp: in STD_LOGIC_VECTOR (2 downto 0);
        BranchAddress: out STD_LOGIC_VECTOR(31 downto 0);
        ALURes: out STD_LOGIC_VECTOR (31 downto 0);
        Zero: out STD_LOGIC);
    end ExecutionUnit;

architecture Behavioral of ExecutionUnit is

signal ALUCtrl: STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
signal ALUInAux: STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
signal ALUResAux: STD_LOGIC_VECTOR(31 downto 0) := (others => '0');

begin

process(ALUOp, func)
begin
    case ALUOp is
        when "000" => 
            case func is
                when "100000" => ALUCtrl <= "000"; -- add
                when "100010" => ALUCtrl <= "001"; -- sub
                when "100100" => ALUCtrl <= "010"; -- and
                when "100101" => ALUCtrl <= "011"; -- or
                when "100110" => ALUCtrl <= "100"; -- xor
                when "101010" => ALUCtrl <= "101"; -- slt
                when "000000" => ALUCtrl <= "110"; -- sll 
                when "000010" => ALUCtrl <= "111"; -- srl 
                when others => ALUCtrl <= (others => 'X');
            end case;
        when "001" => -- addi, lw, sw
            ALUCtrl <= "000"; 
        when "100" => -- sub, beq
            ALUCtrl <= "001"; 
        when "010" => -- andi
            ALUCtrl <= "010";
        when "011" => -- ori
            ALUCtrl <= "011";
        when others =>
            ALUCtrl <= (others => 'X'); 
    end case;
end process;
    
    ALUInAux <= RD2 when ALUSrc = '0' else Ext_Imm;
    
    process(RD1, ALUInAux, ALUCtrl, sa)
    begin
        case ALUCtrl is
            when "000" => ALUResAux <= RD1 + ALUInAux; -- add
            when "001" => ALUResAux <= RD1 - ALUInAux; -- sub
            when "010" => ALUResAux <= RD1 and ALUInAux; -- AND
            when "011" => ALUResAux <= RD1 or ALUInAux; -- OR
            when "100" => ALUResAux <= RD1 xor ALUInAux; -- XOR
            when "101" => -- slt
                if RD1 < ALUInAux then
                    ALUResAux <= X"00000001";
                else
                    ALUResAux <= X"00000000";
                end if;
            when "110" => -- SLL
                ALUResAux <= to_stdlogicvector(to_bitvector(RD1) sll to_integer(unsigned(sa)));
            when "111" => -- SRL
                ALUResAux <= to_stdlogicvector(to_bitvector(RD1) srl to_integer(unsigned(sa)));
            when others => ALUResAux <= (others => '0');
        end case;
    end process;

    Zero <= '1' when ALUResAux = X"00000000" else '0';
    ALURes <=ALUResAux;

    BranchAddress <= PCinc + (Ext_Imm(29 downto 0) & "00");

end Behavioral;
