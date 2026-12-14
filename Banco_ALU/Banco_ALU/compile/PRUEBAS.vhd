-------------------------------------------------------------------------------
--
-- Title       : No Title
-- Design      : Banco_ALU
-- Author      : JaimeVGA
-- Company     : LosYoguis/tTlinCorp
--
-------------------------------------------------------------------------------
--
-- File        : C:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\Banco_ALU\compile\pruebas.vhd
-- Generated   : Wed Sep 30 16:27:41 2026
-- From        : C:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\Banco_ALU\src\pruebas.bde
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


entity PRUEBAS is
  port(
       CLK : in STD_LOGIC;
       WE : in STD_LOGIC;
       INSTR : in STD_LOGIC_VECTOR(31 downto 0)
  );
end PRUEBAS;

architecture PRUEBAS of PRUEBAS is

---- Component declarations -----

component alu_32bit
  port (
       A : in STD_LOGIC_VECTOR(31 downto 0);
       B : in STD_LOGIC_VECTOR(31 downto 0);
       alu_control : in STD_LOGIC_VECTOR(3 downto 0);
       ALU_Result : out STD_LOGIC_VECTOR(31 downto 0);
       Zero : out STD_LOGIC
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
component control_decoder
  port (
       funct3 : in STD_LOGIC_VECTOR(2 downto 0);
       funct7 : in STD_LOGIC_VECTOR(6 downto 0);
       opcode : in STD_LOGIC_VECTOR(6 downto 0);
       alu_control : out STD_LOGIC_VECTOR(3 downto 0)
  );
end component;

---- Signal declarations used on the diagram ----

signal ALU_CONTROL : STD_LOGIC_VECTOR (3 downto 0);
signal ALU_Result : STD_LOGIC_VECTOR (31 downto 0);
signal BUS242 : STD_LOGIC_VECTOR (31 downto 0);
signal BUS74 : STD_LOGIC_VECTOR (31 downto 0);

begin

----  Component instantiations  ----

U1 : alu_32bit
  port map(
       A => BUS242,
       ALU_Result => ALU_Result,
       B => BUS74,
       alu_control => ALU_CONTROL
  );

U2 : BancoDeRegistros
  port map(
       a1(0) => INSTR(15),
       a1(1) => INSTR(16),
       a1(2) => INSTR(17),
       a1(3) => INSTR(18),
       a1(4) => INSTR(19),
       a2(0) => INSTR(20),
       a2(1) => INSTR(21),
       a2(2) => INSTR(22),
       a2(3) => INSTR(23),
       a2(4) => INSTR(24),
       ad(0) => INSTR(7),
       ad(1) => INSTR(8),
       ad(2) => INSTR(9),
       ad(3) => INSTR(10),
       ad(4) => INSTR(11),
       clk => CLK,
       di => ALU_Result,
       do1 => BUS242,
       do2 => BUS74,
       we => WE
  );

U3 : control_decoder
  port map(
       funct3(0) => INSTR(12),
       funct3(1) => INSTR(13),
       funct3(2) => INSTR(14),
       funct7(0) => INSTR(25),
       funct7(1) => INSTR(26),
       funct7(2) => INSTR(27),
       funct7(3) => INSTR(28),
       funct7(4) => INSTR(29),
       funct7(5) => INSTR(30),
       funct7(6) => INSTR(31),
       opcode(0) => INSTR(0),
       opcode(1) => INSTR(1),
       opcode(2) => INSTR(2),
       opcode(3) => INSTR(3),
       opcode(4) => INSTR(4),
       opcode(5) => INSTR(5),
       opcode(6) => INSTR(6),
       alu_control => ALU_CONTROL
  );


end PRUEBAS;
