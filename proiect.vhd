library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity test_env is
       Port ( clk : in STD_LOGIC;
           btn : in STD_LOGIC_VECTOR (4 downto 0);
           sw : in STD_LOGIC_VECTOR (15 downto 0);
           led : out STD_LOGIC_VECTOR (15 downto 0);
           an : out STD_LOGIC_VECTOR (7 downto 0);
           cat : out STD_LOGIC_VECTOR (6 downto 0));

end test_env;

architecture Behavioral of test_env is
    component MPG
        Port (
            enable : out STD_LOGIC;
            btn : in STD_LOGIC;
            clk : in STD_LOGIC
        );
    end component;
    
    component SSD is
        Port ( clk : in STD_LOGIC;
               digits : in STD_LOGIC_VECTOR(31 downto 0);
               an : out STD_LOGIC_VECTOR(7 downto 0);
               cat : out STD_LOGIC_VECTOR(6 downto 0));
    end component;

    component reg_file is 
    port ( clk : in std_logic;  
            enable: in std_logic;
            regwr : in std_logic;
            ra1 : in std_logic_vector(4 downto 0);  
            ra2 : in std_logic_vector(4 downto 0);  
            wa : in std_logic_vector(4 downto 0);  
            wd : in std_logic_vector(31 downto 0);    
            rd1 : out std_logic_vector(31 downto 0);  
            rd2 : out std_logic_vector(31 downto 0)); 
    end component; 
    
    component RAM is
        port (
            clk : in std_logic;
            we : in std_logic;
            en : in std_logic; 
            addr : in std_logic_vector(5 downto 0);
            di : in std_logic_vector(31 downto 0);
            do : out std_logic_vector(31 downto 0)
        );
    end component;
    
    component IFetch is
    Port ( CLK : in STD_LOGIC;
           EN : in STD_LOGIC;
           RST : in STD_LOGIC;
           BranchAdress : in STD_LOGIC_VECTOR (31 downto 0);
           JumpAdress : in STD_LOGIC_VECTOR (31 downto 0);
           Jump : in STD_LOGIC;
           PCSrc : in STD_LOGIC;
           Instruction : out STD_LOGIC_VECTOR (31 downto 0);
           PCp4 : out STD_LOGIC_VECTOR (31 downto 0));
    end component;
    
    component ID is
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
    end component;
    
    component UC is
    Port(Instruction: in STD_LOGIC_VECTOR(5 downto 0);
         RegDst: out STD_LOGIC;
         ExtOp: out STD_LOGIC;
         ALUSrc: out STD_LOGIC;
         Branch: out STD_LOGIC;
         Jump: out STD_LOGIC;
         AluOp: out STD_LOGIC_VECTOR(2 downto 0);
         MemWrite: out STD_LOGIC;
         MemtoReg: out STD_LOGIC;
         RegWrite: out STD_LOGIC);
    end component;
    
    component ExecutionUnit is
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
    end component;
    
    component MEM is
    Port(clk: in STD_LOGIC;
         en: in STD_LOGIC;
         ALUResIn: in STD_LOGIC_VECTOR(31 downto 0);
         RD2: in STD_LOGIC_VECTOR(31 downto 0);
         MemWrite: in STD_LOGIC;
         MemData: out STD_LOGIC_VECTOR(31 downto 0);
         ALUResOut: out STD_LOGIC_VECTOR(31 downto 0));
    end component;
    
    signal Instruction, PCinc : STD_LOGIC_VECTOR(31 downto 0);
    signal digits: STD_LOGIC_VECTOR(31 downto 0);
    signal en, rst : STD_LOGIC;
     
    signal RegWrite: STD_LOGIC := '0';
    signal RegDst: STD_LOGIC := '0';
    signal ExtOp: STD_LOGIC := '0';
    signal RD1:  STD_LOGIC_VECTOR(31 downto 0);
    signal RD2:  STD_LOGIC_VECTOR(31 downto 0);
    signal Ext_imm:  STD_LOGIC_VECTOR(31 downto 0);
    signal func: STD_LOGIC_VECTOR(5 downto 0);
    signal sa: STD_LOGIC_VECTOR(4 downto 0);
    signal WD: STD_LOGIC_VECTOR(31 downto 0);
    
    signal ALUSrc: STD_LOGIC;
    signal Branch: STD_LOGIC;
    signal Jump: STD_LOGIC;
    signal ALUOp: STD_LOGIC_VECTOR(2 downto 0);
    signal MemWrite: STD_LOGIC;
    signal Memtoreg: STD_LOGIC; 
    signal PCsrc: STD_LOGIC;

    signal BranchAdress: STD_LOGIC_VECTOR(31 downto 0);
    signal JumpAdress: STD_LOGIC_VECTOR(31 downto 0);
    signal ALURes: STD_LOGIC_VECTOR(31 downto 0);
    signal zero: STD_LOGIC;
    
    signal MemData: STD_LOGIC_VECTOR(31 downto 0);
    signal ALURes1: STD_LOGIC_VECTOR(31 downto 0);
    
begin
    
    monopulse1: MPG port map (en, btn(0), clk);
    monopulse2: MPG port map (rst, btn(1), clk);
    
    inst_IF: IFetch port map(clk, en, rst, BranchAdress, JumpAdress, Jump, PCSrc, Instruction, PCinc);
    intst_ID: ID port map(clk, en, RegWrite, Instruction(25 downto 0), RegDst, ExtOp, WD, RD1, RD2, Ext_imm, func, sa);
    inst_UC: UC port map(Instruction(31 downto 26), RegDst, ExtOp, ALUSrc, Branch, Jump, ALUOp, MemWrite, MemtoReg, RegWrite);
    inst_EX: ExecutionUnit port map(PCinc, RD1, RD2, Ext_imm, func, sa, ALUSrc, ALUOp, BranchAdress, ALURes, Zero);
    inst_MEM: MEM port map(clk, en, ALURes, RD2, MemWrite, MemData, ALURes1);
    
    WD <= MemData when MemtoReg = '1' else ALURes1;
    PCSrc <= Zero and Branch;
    JumpAdress <= PCinc(31 downto 28) & Instruction(25 downto 0) & "00";
    
    with sw(7 downto 5) select
        digits <= Instruction when "000", 
                  PCinc when "001", 
                  RD1 when "010", 
                  RD2 when "011", 
                  Ext_Imm when "100", 
                  ALURes when "101", 
                  MemData when "110", 
                  WD when "111",
                  (others => 'X') when others;
    
    display: SSD port map(clk, digits, an, cat);
    
end Behavioral;
