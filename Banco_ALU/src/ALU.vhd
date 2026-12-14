library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu_32bit is
    Port (
        A           : in  STD_LOGIC_VECTOR(31 downto 0);
        B           : in  STD_LOGIC_VECTOR(31 downto 0);
        alu_control : in  STD_LOGIC_VECTOR(3 downto 0);
        ALU_Result  : out STD_LOGIC_VECTOR(31 downto 0)
    );
end alu_32bit;

architecture Behavioral of alu_32bit is
    signal result : STD_LOGIC_VECTOR(31 downto 0);
begin
    process(A, B, alu_control)
        variable shift_amt : integer;
    begin
        shift_amt := to_integer(unsigned(B(4 downto 0))); -- Tomamos los 5 LSB de B para desplazamientos

        case alu_control is
            when "0000" => -- Suma
                result <= std_logic_vector(signed(A) + signed(B));
                
            when "0001" => -- Resta
                result <= std_logic_vector(signed(A) - signed(B));
                
            when "0010" => -- SLL (Shift Left Logical)
                result <= std_logic_vector(shift_left(unsigned(A), shift_amt));
                
            when "0100" => -- SLT (Set Less Than - Con signo)
                if signed(A) < signed(B) then
                    result <= x"00000001";
                else
                    result <= x"00000000";
                end if;
                
            when "0110" => -- SLTU (Set Less Than Unsigned - Sin signo)
                if unsigned(A) < unsigned(B) then
                    result <= x"00000001";
                else
                    result <= x"00000000";
                end if;
                
            when "0111" => -- SEQ (Set Equal - Compara si A y B son iguales)
                if A = B then
                    result <= x"00000001";
                else
                    result <= x"00000000";
                end if;

            when "1000" => -- XOR
                result <= A xor B;
                
            when "1010" => -- SRL (Shift Right Logical)
                result <= std_logic_vector(shift_right(unsigned(A), shift_amt));
                
            when "1011" => -- SRA (Shift Right Arithmetic)
                result <= std_logic_vector(shift_right(signed(A), shift_amt));
                
            when "1100" => -- OR
                result <= A or B;
                
            when "1110" => -- AND
                result <= A and B;
                
            when others =>
                result <= (others => '0');
        end case;
    end process;

    ALU_Result <= result;

end Behavioral;