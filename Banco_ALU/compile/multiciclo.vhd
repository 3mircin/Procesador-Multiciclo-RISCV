-------------------------------------------------------------------------------
--
-- Title       : No Title
-- Design      : Banco_ALU
-- Author      : Germircin
-- Company     : Arctix
--
-------------------------------------------------------------------------------
--
-- File        : C:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\compile\multiciclo.vhd
-- Generated   : Fri Dec 11 08:21:40 2026
-- From        : C:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\src\multiciclo.bde
-- By          : Bde2Vhdl ver. 2.6
--
-------------------------------------------------------------------------------
--
-- Description : 
--
-------------------------------------------------------------------------------
-- Design unit header --
library IEEE;
use IEEE.std_logic_1164.all;


entity MultiCiclo is
  port(
       clk : in STD_LOGIC;
       reset : in STD_LOGIC
  );
end MultiCiclo;

architecture MultiCiclo of MultiCiclo is

---- Component declarations -----

component alu_32bit
  port (
       A : in STD_LOGIC_VECTOR(31 downto 0);
       B : in STD_LOGIC_VECTOR(31 downto 0);
       alu_control : in STD_LOGIC_VECTOR(3 downto 0);
       ALU_Result : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component BancoDeRegistros
  port (
       a1 : in STD_LOGIC_VECTOR(4 downto 0);
       a2 : in STD_LOGIC_VECTOR(4 downto 0);
       ad : in STD_LOGIC_VECTOR(4 downto 0);
       clk : in STD_LOGIC;
       di : in STD_LOGIC_VECTOR(31 downto 0);
       we : in STD_LOGIC;
       do1 : out STD_LOGIC_VECTOR(31 downto 0);
       do2 : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component branch_imm_gen
  port (
       instru_11_7 : in STD_LOGIC_VECTOR(4 downto 0);
       instru_31_25 : in STD_LOGIC_VECTOR(6 downto 0);
       imm_b_ext : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component conca
  port (
       imm_31_25 : in STD_LOGIC_VECTOR(6 downto 0);
       imm_De : in STD_LOGIC_VECTOR(4 downto 0);
       imm_fin : out STD_LOGIC_VECTOR(11 downto 0)
  );
end component;
component const_4_gen
  port (
       const_4 : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component control_multiciclo
  port (
       clk : in STD_LOGIC;
       funct3 : in STD_LOGIC_VECTOR(2 downto 0);
       funct7 : in STD_LOGIC_VECTOR(6 downto 0);
       opcode : in STD_LOGIC_VECTOR(6 downto 0);
       reset : in STD_LOGIC;
       alu_control : out STD_LOGIC_VECTOR(3 downto 0);
       alu_src_a : out STD_LOGIC;
       alu_src_b : out STD_LOGIC_VECTOR(1 downto 0);
       br_neg : out STD_LOGIC;
       i_or_d : out STD_LOGIC;
       imm_src : out STD_LOGIC;
       ir_write : out STD_LOGIC;
       mem_write : out STD_LOGIC;
       pc_source : out STD_LOGIC;
       pc_write : out STD_LOGIC;
       pc_write_cond : out STD_LOGIC;
       reg_write : out STD_LOGIC;
       result_src : out STD_LOGIC
  );
end component;
component memoria_unificada
  port (
       IorD : in STD_LOGIC;
       address : in STD_LOGIC_VECTOR(31 downto 0);
       clk : in STD_LOGIC;
       mem_write : in STD_LOGIC;
       write_data : in STD_LOGIC_VECTOR(31 downto 0);
       mem_data : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component mux2to1_1bit
  port (
       d0 : in STD_LOGIC;
       d1 : in STD_LOGIC;
       sel : in STD_LOGIC;
       y : out STD_LOGIC
  );
end component;
component mux2to1_32bit
  port (
       d0 : in STD_LOGIC_VECTOR(31 downto 0);
       d1 : in STD_LOGIC_VECTOR(31 downto 0);
       sel : in STD_LOGIC;
       y : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component mux2to1_5bit
  port (
       d0 : in STD_LOGIC_VECTOR(4 downto 0);
       d1 : in STD_LOGIC_VECTOR(4 downto 0);
       sel : in STD_LOGIC;
       y : out STD_LOGIC_VECTOR(4 downto 0)
  );
end component;
component mux4to1_32bit
  port (
       d0 : in STD_LOGIC_VECTOR(31 downto 0);
       d1 : in STD_LOGIC_VECTOR(31 downto 0);
       d2 : in STD_LOGIC_VECTOR(31 downto 0);
       d3 : in STD_LOGIC_VECTOR(31 downto 0);
       sel : in STD_LOGIC_VECTOR(1 downto 0);
       y : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component pc_register
  port (
       clk : in STD_LOGIC;
       en : in STD_LOGIC;
       next_pc : in STD_LOGIC_VECTOR(31 downto 0);
       reset : in STD_LOGIC;
       pc_out : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component reg_32bit_en
  port (
       clk : in STD_LOGIC;
       d : in STD_LOGIC_VECTOR(31 downto 0);
       en : in STD_LOGIC;
       reset : in STD_LOGIC;
       q : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component sign_extension
  port (
       imm12 : in STD_LOGIC_VECTOR(11 downto 0);
       imm_ext : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;

----     Constants     -----
constant VCC_CONSTANT   : STD_LOGIC := '1';

---- Signal declarations used on the diagram ----

signal ALU_SRC_A : STD_LOGIC;
signal IMM_SRC : STD_LOGIC;
signal IorD : STD_LOGIC;
signal IR_WRITE : STD_LOGIC;
signal NET3102 : STD_LOGIC;
signal NET3198 : STD_LOGIC;
signal NET3215 : STD_LOGIC;
signal NET3293 : STD_LOGIC;
signal NET3378 : STD_LOGIC;
signal NET3384 : STD_LOGIC;
signal NET3414 : STD_LOGIC;
signal NET3454 : STD_LOGIC;
signal NET3462 : STD_LOGIC;
signal NET3489 : STD_LOGIC;
signal NET3521 : STD_LOGIC;
signal VCC : STD_LOGIC;
signal ALU_RESULT : STD_LOGIC_VECTOR (31 downto 0);
signal ALU_SRC_B : STD_LOGIC_VECTOR (1 downto 0);
signal BUS1162 : STD_LOGIC_VECTOR (4 downto 0);
signal BUS1212 : STD_LOGIC_VECTOR (11 downto 0);
signal BUS139 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1749 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1785 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1837 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS2615 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS2650 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS2675 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS2774 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS3034 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS3309 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS3328 : STD_LOGIC_VECTOR (3 downto 0);
signal BUS503 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS658 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS747 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS817 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS838 : STD_LOGIC_VECTOR (31 downto 0);
signal INSTRU : STD_LOGIC_VECTOR (31 downto 0);
signal REG_B : STD_LOGIC_VECTOR (31 downto 0);

begin

----  Component instantiations  ----

U1 : pc_register
  port map(
       clk => clk,
       en => NET3521,
       next_pc => BUS3309,
       pc_out => BUS3034,
       reset => reset
  );

U10 : conca
  port map(
       imm_31_25(0) => INSTRU(25),
       imm_31_25(1) => INSTRU(26),
       imm_31_25(2) => INSTRU(27),
       imm_31_25(3) => INSTRU(28),
       imm_31_25(4) => INSTRU(29),
       imm_31_25(5) => INSTRU(30),
       imm_31_25(6) => INSTRU(31),
       imm_De => BUS1162,
       imm_fin => BUS1212
  );

U11 : sign_extension
  port map(
       imm12 => BUS1212,
       imm_ext => BUS1785
  );

U12 : branch_imm_gen
  port map(
       instru_11_7(0) => INSTRU(7),
       instru_11_7(1) => INSTRU(8),
       instru_11_7(2) => INSTRU(9),
       instru_11_7(3) => INSTRU(10),
       instru_11_7(4) => INSTRU(11),
       instru_31_25(0) => INSTRU(25),
       instru_31_25(1) => INSTRU(26),
       instru_31_25(2) => INSTRU(27),
       instru_31_25(3) => INSTRU(28),
       instru_31_25(4) => INSTRU(29),
       instru_31_25(5) => INSTRU(30),
       instru_31_25(6) => INSTRU(31),
       imm_b_ext => BUS2675
  );

U13 : const_4_gen
  port map(
       const_4 => BUS2650
  );

U14 : mux2to1_32bit
  port map(
       d0 => BUS3034,
       d1 => BUS1749,
       sel => ALU_SRC_A,
       y => BUS1837
  );

NET3521 <= NET3489 or NET3462;

U16 : alu_32bit
  port map(
       A => BUS1837,
       ALU_Result => ALU_RESULT,
       B => BUS2774,
       alu_control => BUS3328
  );

U17_ALUout : reg_32bit_en
  port map(
       clk => clk,
       d => ALU_RESULT,
       en => VCC,
       q => BUS2615,
       reset => reset
  );

U18 : mux4to1_32bit
  port map(
       d0 => REG_B,
       d1 => BUS2650,
       d2 => BUS1785,
       d3 => BUS2675,
       sel => ALU_SRC_B,
       y => BUS2774
  );

U19 : control_multiciclo
  port map(
       funct3(0) => INSTRU(12),
       funct3(1) => INSTRU(13),
       funct3(2) => INSTRU(14),
       funct7(0) => INSTRU(25),
       funct7(1) => INSTRU(26),
       funct7(2) => INSTRU(27),
       funct7(3) => INSTRU(28),
       funct7(4) => INSTRU(29),
       funct7(5) => INSTRU(30),
       funct7(6) => INSTRU(31),
       opcode(0) => INSTRU(0),
       opcode(1) => INSTRU(1),
       opcode(2) => INSTRU(2),
       opcode(3) => INSTRU(3),
       opcode(4) => INSTRU(4),
       opcode(5) => INSTRU(5),
       opcode(6) => INSTRU(6),
       alu_control => BUS3328,
       alu_src_a => ALU_SRC_A,
       alu_src_b => ALU_SRC_B,
       br_neg => NET3384,
       clk => clk,
       i_or_d => IorD,
       imm_src => IMM_SRC,
       ir_write => IR_WRITE,
       mem_write => NET3102,
       pc_source => NET3293,
       pc_write => NET3489,
       pc_write_cond => NET3414,
       reg_write => NET3215,
       reset => reset,
       result_src => NET3198
  );

U2 : mux2to1_32bit
  port map(
       d0 => BUS3034,
       d1 => BUS2615,
       sel => IorD,
       y => BUS139
  );

U20 : mux2to1_32bit
  port map(
       d0 => ALU_RESULT,
       d1 => BUS2615,
       sel => NET3293,
       y => BUS3309
  );

U3 : memoria_unificada
  port map(
       IorD => IorD,
       address => BUS139,
       clk => clk,
       mem_data => BUS503,
       mem_write => NET3102,
       write_data => REG_B
  );

U4_IR : reg_32bit_en
  port map(
       clk => clk,
       d => BUS503,
       en => IR_WRITE,
       q => INSTRU,
       reset => reset
  );

U5_MDR : reg_32bit_en
  port map(
       clk => clk,
       d => BUS503,
       en => VCC,
       q => BUS658,
       reset => reset
  );

U6 : mux2to1_1bit
  port map(
       d0 => ALU_RESULT(0),
       d1 => NET3378,
       sel => NET3384,
       y => NET3454
  );

NET3378 <= not(ALU_RESULT(0));

U7_MEMtoREG : mux2to1_32bit
  port map(
       d0 => BUS2615,
       d1 => BUS658,
       sel => NET3198,
       y => BUS747
  );

NET3462 <= NET3414 and NET3454;

U8_BR : BancoDeRegistros
  port map(
       a1(0) => INSTRU(15),
       a1(1) => INSTRU(16),
       a1(2) => INSTRU(17),
       a1(3) => INSTRU(18),
       a1(4) => INSTRU(19),
       a2(0) => INSTRU(20),
       a2(1) => INSTRU(21),
       a2(2) => INSTRU(22),
       a2(3) => INSTRU(23),
       a2(4) => INSTRU(24),
       ad(0) => INSTRU(7),
       ad(1) => INSTRU(8),
       ad(2) => INSTRU(9),
       ad(3) => INSTRU(10),
       ad(4) => INSTRU(11),
       clk => clk,
       di => BUS747,
       do1 => BUS817,
       do2 => BUS838,
       we => NET3215
  );

U9 : mux2to1_5bit
  port map(
       d0(0) => INSTRU(20),
       d0(1) => INSTRU(21),
       d0(2) => INSTRU(22),
       d0(3) => INSTRU(23),
       d0(4) => INSTRU(24),
       d1(0) => INSTRU(7),
       d1(1) => INSTRU(8),
       d1(2) => INSTRU(9),
       d1(3) => INSTRU(10),
       d1(4) => INSTRU(11),
       sel => IMM_SRC,
       y => BUS1162
  );

UR_A : reg_32bit_en
  port map(
       clk => clk,
       d => BUS817,
       en => VCC,
       q => BUS1749,
       reset => reset
  );

UR_B : reg_32bit_en
  port map(
       clk => clk,
       d => BUS838,
       en => VCC,
       q => REG_B,
       reset => reset
  );


---- Power , ground assignment ----

VCC <= VCC_CONSTANT;

end MultiCiclo;
