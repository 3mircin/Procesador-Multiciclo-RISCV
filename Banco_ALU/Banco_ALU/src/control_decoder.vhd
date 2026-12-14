															 library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_decoder is
    Port (
        opcode      : in  STD_LOGIC_VECTOR(6 downto 0);
        funct3      : in  STD_LOGIC_VECTOR(2 downto 0);
        funct7      : in  STD_LOGIC_VECTOR(6 downto 0);
        alu_control : out STD_LOGIC_VECTOR(3 downto 0)
    );
end control_decoder;

architecture Behavioral of control_decoder is
    signal op_select : STD_LOGIC_VECTOR(3 downto 0);
begin
    -- Concatenamos solo el bit 5 de funct7 junto con funct3 (4 bits en total)
    op_select <= funct7(5) & funct3;

    process(opcode, op_select)
    begin
        -- Verificamos que sea una instruccion Tipo R (opcode 0110011)
        if opcode = "0110011" then
            case op_select is
                when "0000" => alu_control <= "0000"; -- add (suma)
                when "1000" => alu_control <= "0001"; -- sub (resta)
                when "0001" => alu_control <= "0010"; -- sll
                when "0010" => alu_control <= "0100"; -- slt
                when "0011" => alu_control <= "0110"; -- sltu
                when "0100" => alu_control <= "1000"; -- xor
                when "0101" => alu_control <= "1010"; -- srl
                when "1101" => alu_control <= "1011"; -- sra
                when "0110" => alu_control <= "1100"; -- or
                when "0111" => alu_control <= "1110"; -- and
                when others => alu_control <= "0000"; -- Valor por defecto
            end case;
        else
            alu_control <= "0000"; -- Si no es tipo R
        end if;
    end process;

end Behavioral;																  

--Suma 0000				 
--Resta 0001
--sll 0010
--slt 0100	
--sltu 	 0110
-- xor  1000
-- srl	 1010
-- sra	 1011
-- or	1100	   
-- and 	 1110	   
-- default 0000