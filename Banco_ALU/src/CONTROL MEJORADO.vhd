library ieee;
use ieee.std_logic_1164.all;

entity control_decoder_mejorado is
    port (
        funct7      : in  std_logic_vector(6 downto 0); -- INSTR(31 downto 25)
        funct3      : in  std_logic_vector(2 downto 0); -- INSTR(14 downto 12)
        opcode      : in  std_logic_vector(6 downto 0); -- INSTR(6 downto 0)
        alu_control : out std_logic_vector(3 downto 0); -- Operación para la ALU
        alu_src     : out std_logic;                    -- 0 = Reg rs2, 1 = Inmediato
        reg_write   : out std_logic;                    -- wer (1 = Escribe en Banco)
        mem_write   : out std_logic;                    -- wem (1 = Escribe en Memoria)
        result_src  : out std_logic;                    -- alu2reg (0 = ALU, 1 = Memoria)
        imm_src     : out std_logic;                    -- imm_rd (0 = Tipo I/L, 1 = Tipo S)
        branch      : out std_logic;                    -- 1 = Instrucción de Salto (Tipo B)
        br_neg      : out std_logic                     -- 0 = BEQ (Directo), 1 = BNE (Invertido)
    );
end entity control_decoder_mejorado;

architecture Behavioral of control_decoder_mejorado is
    signal concat_control : std_logic_vector(16 downto 0);
begin

    concat_control <= funct7 & funct3 & opcode;

    process(opcode, funct3, funct7, concat_control)
    begin
        -- Valores por defecto de seguridad
        alu_control <= "0000";
        alu_src     <= '0';
        reg_write   <= '0';
        mem_write   <= '0';
        result_src  <= '0';
        imm_src     <= '0';
        branch      <= '0';
        br_neg      <= '0';

        case opcode is

            ------------------------------------------------------------------
            -- INSTRUCCIONES TIPO R (opcode = "0110011")
            ------------------------------------------------------------------
            when "0110011" =>
                alu_src    <= '0';
                reg_write  <= '1';
                mem_write  <= '0';
                result_src <= '0';
                imm_src    <= '0';
                branch     <= '0';
                br_neg     <= '0';

                case concat_control(16 downto 7) is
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

            ------------------------------------------------------------------
            -- INSTRUCCIONES TIPO I ARITMÉTICAS/LÓGICAS (opcode = "0010011")
            ------------------------------------------------------------------
            when "0010011" =>
                alu_src    <= '1';
                reg_write  <= '1';
                mem_write  <= '0';
                result_src <= '0';
                imm_src    <= '0';
                branch     <= '0';
                br_neg     <= '0';

                case funct3 is
                    when "000" => alu_control <= "0000"; -- addi
                    when "001" => alu_control <= "0010"; -- slli
                    when "010" => alu_control <= "0100"; -- slti
                    when "011" => alu_control <= "0110"; -- sltui
                    when "100" => alu_control <= "1000"; -- xori
                    when "101" => 
                        if funct7(5) = '1' then
                            alu_control <= "1011"; -- srai
                        else
                            alu_control <= "1010"; -- srli
                        end if;
                    when "110" => alu_control <= "1100"; -- ori
                    when "111" => alu_control <= "1110"; -- andi
                    when others => alu_control <= "0000";
                end case;

            ------------------------------------------------------------------
            -- INSTRUCCIONES TIPO LOAD (opcode = "0000011")
            ------------------------------------------------------------------
            when "0000011" =>
                alu_src     <= '1';
                reg_write   <= '1';
                mem_write   <= '0';
                result_src  <= '1';
                imm_src     <= '0';
                branch      <= '0';
                br_neg      <= '0';
                alu_control <= "0000"; -- Suma dirección base

            ------------------------------------------------------------------
            -- INSTRUCCIONES TIPO STORE (opcode = "0100011")
            ------------------------------------------------------------------
            when "0100011" =>
                alu_src     <= '1';
                reg_write   <= '0';
                mem_write   <= '1';
                result_src  <= '0';
                imm_src     <= '1'; -- Usa formato Tipo S
                branch      <= '0';
                br_neg      <= '0';
                alu_control <= "0000"; -- Suma dirección base

            ------------------------------------------------------------------
            -- INSTRUCCIONES TIPO B / BRANCH (opcode = "1100011")
            ------------------------------------------------------------------
            when "1100011" =>
                alu_src     <= '0';     -- Compara los dos registros rs1 y rs2
                reg_write   <= '0';     -- No escribe en Banco de Registros
                mem_write   <= '0';     -- No escribe en memoria
                result_src  <= '0';
                imm_src     <= '0';
                branch      <= '1';     -- HABILITA LA COMPUERTA AND DEL SALTO

                case funct3 is
                    when "000" => -- BEQ (Branch if Equal)
                        alu_control <= "0111"; -- Función SEQ en la ALU (A == B)
                        br_neg      <= '0';    -- Toma la salida directa de SEQ

                    when "001" => -- BNE (Branch if Not Equal)
                        alu_control <= "0111"; -- Función SEQ en la ALU (A == B)
                        br_neg      <= '1';    -- Invierte el resultado de SEQ

                    when "100" => -- BLT (Branch if Less Than)
                        alu_control <= "0100"; -- Función SLT en la ALU (A < B)
                        br_neg      <= '0';

                    when "110" => -- BLTU (Branch if Less Than Unsigned)
                        alu_control <= "0110"; -- Función SLTU en la ALU
                        br_neg      <= '0';

                    when others =>
                        alu_control <= "0111";
                        br_neg      <= '0';
                end case;

            ------------------------------------------------------------------
            -- DEFAULT
            ------------------------------------------------------------------
            when others =>
                alu_control <= "0000";
                alu_src     <= '0';
                reg_write   <= '0';
                mem_write   <= '0';
                result_src  <= '0';
                imm_src     <= '0';
                branch      <= '0';
                br_neg      <= '0';

        end case;
    end process;

end architecture Behavioral;