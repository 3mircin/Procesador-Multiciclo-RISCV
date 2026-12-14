library ieee;
use ieee.std_logic_1164.all;

entity control_multiciclo is
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        funct7        : in  std_logic_vector(6 downto 0); -- IR(31 downto 25)
        funct3        : in  std_logic_vector(2 downto 0); -- IR(14 downto 12)
        opcode        : in  std_logic_vector(6 downto 0); -- IR(6 downto 0)
        pc_write      : out std_logic;
        pc_write_cond : out std_logic;
        i_or_d        : out std_logic;
        mem_write     : out std_logic;
        ir_write      : out std_logic;
        result_src    : out std_logic;                    -- 0 = ALUOut, 1 = MDR
        reg_write     : out std_logic;
        alu_src_a     : out std_logic;                    -- 0 = OldPC, 1 = Reg A
        alu_src_b     : out std_logic_vector(1 downto 0); -- 00=B, 01=4, 10=Imm_IS, 11=Imm_B
        pc_source     : out std_logic;                    -- 0 = ALU_Result, 1 = ALUOut
        imm_src       : out std_logic;                    -- 0 = Tipo I/L, 1 = Tipo S
        br_neg        : out std_logic;                    -- 0 = Directo (BEQ/BLT), 1 = Invertido (BNE/BGE)
        alu_control   : out std_logic_vector(3 downto 0)
    );
end entity control_multiciclo;

architecture Behavioral of control_multiciclo is
    type state_type is (
        S0_FETCH, S1_DECODE, S2_EXEC_RI, S3_WB_RI,
        S4_MEM_ADR, S5_MEM_READ, S6_WB_LOAD, S7_MEM_WRITE, S8_BRANCH
    );
    signal state, next_state : state_type;
    signal alu_op_mode       : std_logic_vector(1 downto 0);
    signal concat_r          : std_logic_vector(9 downto 0);
begin
    concat_r <= funct7 & funct3;

    process(clk, reset)
    begin
        if reset = '1' then
            state <= S0_FETCH;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    process(state, opcode)
    begin
        case state is
            when S0_FETCH => next_state <= S1_DECODE;
            when S1_DECODE =>
                case opcode is
                    when "0110011" | "0010011" => next_state <= S2_EXEC_RI;
                    when "0000011" | "0100011" => next_state <= S4_MEM_ADR;
                    when "1100011"             => next_state <= S8_BRANCH;
                    when others                => next_state <= S0_FETCH;
                end case;
            when S2_EXEC_RI   => next_state <= S3_WB_RI;
            when S3_WB_RI     => next_state <= S0_FETCH;
            when S4_MEM_ADR   =>
                if opcode = "0000011" then next_state <= S5_MEM_READ;
                else next_state <= S7_MEM_WRITE; end if;
            when S5_MEM_READ  => next_state <= S6_WB_LOAD;
            when S6_WB_LOAD   => next_state <= S0_FETCH;
            when S7_MEM_WRITE => next_state <= S0_FETCH;
            when S8_BRANCH    => next_state <= S0_FETCH;
            when others       => next_state <= S0_FETCH;
        end case;
    end process;

    process(state, opcode, funct3)
    begin
        pc_write      <= '0';
        pc_write_cond <= '0';
        i_or_d        <= '0';
        mem_write     <= '0';
        ir_write      <= '0';
        result_src    <= '0';
        reg_write     <= '0';
        alu_src_a     <= '0';
        alu_src_b     <= "00";
        pc_source     <= '0';
        imm_src       <= '0';
        br_neg        <= '0';
        alu_op_mode   <= "00";

        case state is
            when S0_FETCH =>
                i_or_d      <= '0';
                ir_write    <= '1';
                alu_src_a   <= '0';
                alu_src_b   <= "01";
                alu_op_mode <= "00";
                pc_source   <= '0';
                pc_write    <= '1';

            when S1_DECODE =>
                alu_src_a   <= '0';
                alu_src_b   <= "11";
                alu_op_mode <= "00";

            when S2_EXEC_RI =>
                alu_src_a <= '1';
                if opcode = "0110011" then
                    alu_src_b <= "00"; alu_op_mode <= "01";
                else
                    alu_src_b <= "10"; alu_op_mode <= "10";
                end if;

            when S3_WB_RI =>
                result_src <= '0';
                reg_write  <= '1';

            when S4_MEM_ADR =>
                alu_src_a   <= '1';
                alu_src_b   <= "10";
                alu_op_mode <= "00";
                if opcode = "0100011" then imm_src <= '1';
                else imm_src <= '0'; end if;

            when S5_MEM_READ =>
                i_or_d <= '1';

            when S6_WB_LOAD =>
                result_src <= '1';
                reg_write  <= '1';

            when S7_MEM_WRITE =>
                i_or_d    <= '1';
                mem_write <= '1';

            when S8_BRANCH =>
                alu_src_a     <= '1';
                alu_src_b     <= "00";
                alu_op_mode   <= "11";
                pc_source     <= '1';
                pc_write_cond <= '1';
                if funct3 = "001" or funct3 = "101" or funct3 = "111" then
                    br_neg <= '1'; -- BNE, BGE, BGEU
                else
                    br_neg <= '0'; -- BEQ, BLT, BLTU
                end if;
        end case;
    end process;

    process(alu_op_mode, concat_r, funct3, funct7)
    begin
        case alu_op_mode is
            when "00" => alu_control <= "0000";
            when "01" =>
                case concat_r is
                    when "0000000000" => alu_control <= "0000"; -- add
                    when "0100000000" => alu_control <= "0001"; -- sub
                    when "0000000001" => alu_control <= "0010"; -- sll
                    when "0000000010" => alu_control <= "0100"; -- slt
                    when "0000000011" => alu_control <= "0110"; -- sltu
                    when "0000000100" => alu_control <= "1000"; -- xor
                    when "0000000101" => alu_control <= "1010"; -- srl
                    when "0100000101" => alu_control <= "1011"; -- sra
                    when "0000000110" => alu_control <= "1100"; -- or
                    when "0000000111" => alu_control <= "1110"; -- and
                    when others       => alu_control <= "0000";
                end case;
            when "10" =>
                case funct3 is
                    when "000" => alu_control <= "0000"; -- addi
                    when "001" => alu_control <= "0010"; -- slli
                    when "010" => alu_control <= "0100"; -- slti
                    when "011" => alu_control <= "0110"; -- sltui
                    when "100" => alu_control <= "1000"; -- xori
                    when "101" =>
                        if funct7(5) = '1' then alu_control <= "1011";
                        else alu_control <= "1010"; end if;
                    when "110" => alu_control <= "1100"; -- ori
                    when "111" => alu_control <= "1110"; -- andi
                    when others => alu_control <= "0000";
                end case;
            when "11" =>
                case funct3 is
                    when "000" => alu_control <= "0111"; -- BEQ
                    when "001" => alu_control <= "0111"; -- BNE
                    when "100" => alu_control <= "0100"; -- BLT
                    when "101" => alu_control <= "0100"; -- BGE
                    when "110" => alu_control <= "0110"; -- BLTU
                    when "111" => alu_control <= "0110"; -- BGEU
                    when others => alu_control <= "0111";
                end case;
            when others => alu_control <= "0000";
        end case;
    end process;
end architecture Behavioral;