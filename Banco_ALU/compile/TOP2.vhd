-------------------------------------------------------------------------------
--
-- Title       : No Title
-- Design      : Banco_ALU
-- Author      : JaimeVGA
-- Company     : LosYoguis/tTlinCorp
--
-------------------------------------------------------------------------------
--
-- File        : c:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\compile\TOP2.vhd
-- Generated   : Sun Nov 29 22:44:35 2026
-- From        : c:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\src\TOP2.bde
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


entity TOP2 is
  port(
       clk : in STD_LOGIC;
       reset_pc : in STD_LOGIC
  );
end TOP2;

architecture TOP2 of TOP2 is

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
component control_decoder_mejorado
  port (
       funct3 : in STD_LOGIC_VECTOR(2 downto 0);
       funct7 : in STD_LOGIC_VECTOR(6 downto 0);
       opcode : in STD_LOGIC_VECTOR(6 downto 0);
       alu_control : out STD_LOGIC_VECTOR(3 downto 0);
       alu_src : out STD_LOGIC;
       br_neg : out STD_LOGIC;
       branch : out STD_LOGIC;
       imm_src : out STD_LOGIC;
       mem_write : out STD_LOGIC;
       reg_write : out STD_LOGIC;
       result_src : out STD_LOGIC
  );
end component;
component data_memory
  port (
       address : in STD_LOGIC_VECTOR(31 downto 0);
       clk : in STD_LOGIC;
       mem_write : in STD_LOGIC;
       write_data : in STD_LOGIC_VECTOR(31 downto 0);
       read_data : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component instruction_memory_2
  port (
       addr : in STD_LOGIC_VECTOR(31 downto 0);
       data : out STD_LOGIC_VECTOR(31 downto 0)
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
component pc_adder
  port (
       increment : in STD_LOGIC_VECTOR(31 downto 0);
       pc_in : in STD_LOGIC_VECTOR(31 downto 0);
       next_pc : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component pc_register
  port (
       clk : in STD_LOGIC;
       next_pc : in STD_LOGIC_VECTOR(31 downto 0);
       reset : in STD_LOGIC;
       pc_out : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;
component sign_extension
  port (
       imm12 : in STD_LOGIC_VECTOR(11 downto 0);
       imm_ext : out STD_LOGIC_VECTOR(31 downto 0)
  );
end component;

---- Signal declarations used on the diagram ----

signal alu_src : STD_LOGIC;
signal Imm_SRC : STD_LOGIC;
signal mem_write : STD_LOGIC;
signal NET1521 : STD_LOGIC;
signal NET1569 : STD_LOGIC;
signal NET1573 : STD_LOGIC;
signal NET1579 : STD_LOGIC;
signal NET1657 : STD_LOGIC;
signal reg_write : STD_LOGIC;
signal resultado_src : STD_LOGIC;
signal ALU_CONTROL : STD_LOGIC_VECTOR (3 downto 0);
signal ALU_Result : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1667 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1686 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1707 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1759 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS1802 : STD_LOGIC_VECTOR (4 downto 0);
signal BUS1815 : STD_LOGIC_VECTOR (11 downto 0);
signal BUS1832 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS894 : STD_LOGIC_VECTOR (31 downto 0);
signal do1 : STD_LOGIC_VECTOR (31 downto 0);
signal do2 : STD_LOGIC_VECTOR (31 downto 0);
signal Inmediato : STD_LOGIC_VECTOR (31 downto 0);
signal INSTRU : STD_LOGIC_VECTOR (31 downto 0);
signal Read_data : STD_LOGIC_VECTOR (31 downto 0);
signal Resultado_Final : STD_LOGIC_VECTOR (31 downto 0);

begin

----  Component instantiations  ----

U1 : BancoDeRegistros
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
       di => Resultado_Final,
       do1 => do1,
       do2 => do2,
       we => reg_write
  );

NET1657 <= NET1579 and NET1521;

U11 : mux2to1_1bit
  port map(
       d0 => ALU_Result(0),
       d1 => NET1569,
       sel => NET1573,
       y => NET1579
  );

NET1569 <= not(ALU_Result(0));

U13 : branch_imm_gen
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
       imm_b_ext => BUS1667
  );

U14 : mux2to1_32bit
  port map(
       d0 => BUS1832,
       d1 => BUS1667,
       sel => NET1657,
       y => BUS1686
  );

U15 : pc_adder
  port map(
       increment => BUS1686,
       next_pc => BUS1759,
       pc_in => BUS1707
  );

U16 : pc_register
  port map(
       clk => clk,
       next_pc => BUS1759,
       pc_out => BUS1707,
       reset => reset_pc
  );

U17 : conca
  port map(
       imm_31_25(0) => INSTRU(25),
       imm_31_25(1) => INSTRU(26),
       imm_31_25(2) => INSTRU(27),
       imm_31_25(3) => INSTRU(28),
       imm_31_25(4) => INSTRU(29),
       imm_31_25(5) => INSTRU(30),
       imm_31_25(6) => INSTRU(31),
       imm_De => BUS1802,
       imm_fin => BUS1815
  );

U18 : const_4_gen
  port map(
       const_4 => BUS1832
  );

U2 : control_decoder_mejorado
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
       alu_control => ALU_CONTROL,
       alu_src => alu_src,
       br_neg => NET1573,
       branch => NET1521,
       imm_src => Imm_SRC,
       mem_write => mem_write,
       reg_write => reg_write,
       result_src => resultado_src
  );

U3 : mux2to1_32bit
  port map(
       d0 => do2,
       d1 => Inmediato,
       sel => alu_src,
       y => BUS894
  );

U4 : sign_extension
  port map(
       imm12 => BUS1815,
       imm_ext => Inmediato
  );

U5 : alu_32bit
  port map(
       A => do1,
       ALU_Result => ALU_Result,
       B => BUS894,
       alu_control => ALU_CONTROL
  );

U6 : data_memory
  port map(
       address => ALU_Result,
       clk => clk,
       mem_write => mem_write,
       read_data => Read_data,
       write_data => do2
  );

U7 : mux2to1_32bit
  port map(
       d0 => ALU_Result,
       d1 => Read_data,
       sel => resultado_src,
       y => Resultado_Final
  );

U8 : mux2to1_5bit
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
       sel => Imm_SRC,
       y => BUS1802
  );

U9 : instruction_memory_2
  port map(
       addr => BUS1707,
       data => INSTRU
  );


end TOP2;
