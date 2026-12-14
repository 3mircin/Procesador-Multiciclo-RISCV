-------------------------------------------------------------------------------
--
-- Title       : 
-- Design      : Banco_ALU
-- Author      : 
-- Company     : 
--
-------------------------------------------------------------------------------
--
-- File        : c:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\compile\control_multiciclo.vhd
-- Generated   : 12/02/26 10:29:28
-- From        : c:\Users\KATANA 15 HX B14W\Downloads\Banco_ALU\Banco_ALU\src\control_multiciclo.asf
-- By          : FSM2VHDL ver. 5.0.5.4
--
-------------------------------------------------------------------------------
--
-- Description : 
--
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
entity control_multiciclo is 
	port (
		clk: in STD_LOGIC;
		funct3: in STD_LOGIC_VECTOR (2 downto 0);
		funct7: in STD_LOGIC_VECTOR (6 downto 0);
		opcode: in STD_LOGIC_VECTOR (6 downto 0);
		reset: in STD_LOGIC;
		alu_control: out STD_LOGIC_VECTOR (3 downto 0);
		alu_src_a: out STD_LOGIC;
		alu_src_b: out STD_LOGIC_VECTOR (1 downto 0);
		br_neg: out STD_LOGIC;
		i_or_d: out STD_LOGIC;
		imm_src: out STD_LOGIC;
		ir_write: out STD_LOGIC;
		mem_write: out STD_LOGIC;
		pc_source: out STD_LOGIC;
		pc_write: out STD_LOGIC;
		pc_write_cond: out STD_LOGIC;
		reg_write: out STD_LOGIC;
		result_src: out STD_LOGIC);
end control_multiciclo;

architecture Behavioral of control_multiciclo is

-- diagram signals declarations
signal alu_op_mode: STD_LOGIC_VECTOR (1 downto 0);
signal concat_r: STD_LOGIC_VECTOR (9 downto 0);

-- SYMBOLIC ENCODED state machine: state
type state_type is (
    S0_FETCH, S1_DECODE, S2_EXEC_RI, S3_WB_RI, S4_MEM_ADR, S5_MEM_READ, S6_WB_LOAD, S7_MEM_WRITE, S8_BRANCH
);
signal state: state_type;

begin

-- concurrent signals assignments

concat_r <= funct7 & funct3;
process(alu_op_mode, concat_r, funct3, funct7)
    begin
        case alu_op_mode is
            when "00" => alu_control <= "0000";
            when "01" =>
                case concat_r is
                    when "0000000000" => alu_control <= "0000";
                    -- add
                    when "0100000000" => alu_control <= "0001";
                    -- sub
                    when "0000000001" => alu_control <= "0010";
                    -- sll
                    when "0000000010" => alu_control <= "0100";
                    -- slt
                    when "0000000011" => alu_control <= "0110";
                    -- sltu
                    when "0000000100" => alu_control <= "1000";
                    -- xor
                    when "0000000101" => alu_control <= "1010";
                    -- srl
                    when "0100000101" => alu_control <= "1011";
                    -- sra
                    when "0000000110" => alu_control <= "1100";
                    -- or
                    when "0000000111" => alu_control <= "1110";
                    -- and
                    when others       => alu_control <= "0000";
                end case;
            when "10" =>
                case funct3 is
                    when "000" => alu_control <= "0000";
                    -- addi
                    when "001" => alu_control <= "0010";
                    -- slli
                    when "010" => alu_control <= "0100";
                    -- slti
                    when "011" => alu_control <= "0110";
                    -- sltui
                    when "100" => alu_control <= "1000";
                    -- xori
                    when "101" =>
                        if funct7(5) = '1' then alu_control <= "1011";
                        else alu_control <= "1010";
                        end if;
                    when "110" => alu_control <= "1100";
                    -- ori
                    when "111" => alu_control <= "1110";
                    -- andi
                    when others => alu_control <= "0000";
                end case;
            when "11" =>
                case funct3 is
                    when "000" => alu_control <= "0111";
                    -- BEQ
                    when "001" => alu_control <= "0111";
                    -- BNE
                    when "100" => alu_control <= "0100";
                    -- BLT
                    when "110" => alu_control <= "0110";
                    -- BLTU
                    when others => alu_control <= "0111";
                end case;
            when others => alu_control <= "0000";
        end case;
    end process;

----------------------------------------------------------------------
-- Machine: state
----------------------------------------------------------------------
state_machine: process (clk, reset)
begin
	if reset='1' then	
		state <= S0_FETCH;
		-- Set default values for outputs, signals and variables
		-- ...
	elsif clk'event and clk = '1' then
		-- Set default values for outputs, signals and variables
		-- ...
		case state is
			when S0_FETCH =>
				state <= S1_DECODE;
			when S1_DECODE =>
				if or opcode="0010011"opcode="0110011" then	
					state <= S2_EXEC_RI;
				elsif or opcode="0000011"opcode="0100011" then	
					state <= S4_MEM_ADR;
				elsif opcode="1100011" then	
					state <= S8_BRANCH;
				else
					state <= S0_FETCH;
				end if;
			when S2_EXEC_RI =>
				state <= S3_WB_RI;
			when S3_WB_RI =>
				state <= S0_FETCH;
			when S4_MEM_ADR =>
				if opcode="0000011" then	
					state <= S5_MEM_READ;
				else
					state <= S7_MEM_WRITE;
				end if;
			when S5_MEM_READ =>
				state <= S6_WB_LOAD;
			when S6_WB_LOAD =>
				state <= S0_FETCH;
			when S7_MEM_WRITE =>
				state <= S0_FETCH;
			when S8_BRANCH =>
				state <= S0_FETCH;
			when others =>
				-- trap state
				state <= S0_FETCH;
		end case;
	end if;
end process;

-- signal assignment statements for combinatorial outputs
i_or_d_assignment:
i_or_d <= '0' when (state = S0_FETCH) else
          '1' when (state = S5_MEM_READ) else
          '1' when (state = S7_MEM_WRITE) else
          '0';

ir_write_assignment:
ir_write <= '1' when (state = S0_FETCH) else
            '0';

alu_src_a_assignment:
alu_src_a <= '0' when (state = S0_FETCH) else
             '0' when (state = S1_DECODE) else
             '1' when (state = S2_EXEC_RI) else
             '1' when (state = S4_MEM_ADR) else
             '1' when (state = S8_BRANCH) else
             '0';

alu_src_b_assignment:
alu_src_b <= "01" when (state = S0_FETCH) else
             "11" when (state = S1_DECODE) else
             "00" when (state = S2_EXEC_RI and (opcode="0110011")) else
             "10" when (state = S2_EXEC_RI and not(opcode="0110011")) else
             "10" when (state = S4_MEM_ADR) else
             "00" when (state = S8_BRANCH) else
             "00";

alu_op_mode_assignment:
alu_op_mode <= "00" when (state = S0_FETCH) else
               "00" when (state = S1_DECODE) else
               "01" when (state = S2_EXEC_RI and (opcode="0110011")) else
               "10" when (state = S2_EXEC_RI and not(opcode="0110011")) else
               "00" when (state = S4_MEM_ADR) else
               "11" when (state = S8_BRANCH) else
               "00";

pc_source_assignment:
pc_source <= '0' when (state = S0_FETCH) else
             '1' when (state = S8_BRANCH) else
             '0';

pc_write_assignment:
pc_write <= '1' when (state = S0_FETCH) else
            '0';

result_src_assignment:
result_src <= '0' when (state = S3_WB_RI) else
              '1' when (state = S6_WB_LOAD) else
              '0';

reg_write_assignment:
reg_write <= '1' when (state = S3_WB_RI) else
             '1' when (state = S6_WB_LOAD) else
             '0';

imm_src_assignment:
imm_src <= '1' when (state = S4_MEM_ADR and (opcode="0100011")) else
           '0' when (state = S4_MEM_ADR and not(opcode="0100011")) else
           '0';

mem_write_assignment:
mem_write <= '1' when (state = S7_MEM_WRITE) else
             '0';

pc_write_cond_assignment:
pc_write_cond <= '1' when (state = S8_BRANCH) else
                 '0';

br_neg_assignment:
br_neg <= '1' when (state = S8_BRANCH and (funct3="001")) else
          '0' when (state = S8_BRANCH and not(funct3="001")) else
          '0';

end Behavioral;
