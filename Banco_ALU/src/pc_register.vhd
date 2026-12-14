library ieee;
use ieee.std_logic_1164.all;

entity pc_register is
    port (
        clk     : in  std_logic;                     -- Reloj del sistema
        reset   : in  std_logic;                     -- Reset asíncrono (reinicia a 0)
        en      : in  std_logic;                     -- Habilitación de escritura (PCWrite / Branch)
        next_pc : in  std_logic_vector(31 downto 0); -- Nueva dirección calculada (desde PCSource mux)
        pc_out  : out std_logic_vector(31 downto 0)  -- Dirección actual del programa
    );
end entity pc_register;

architecture Behavioral of pc_register is
begin

    process(clk, reset)
    begin
        if reset = '1' then
            pc_out <= (others => '0'); -- Reinicia la ejecución en la dirección 0x00000000
        elsif rising_edge(clk) then
            if en = '1' then
                pc_out <= next_pc;     -- Solo actualiza el PC cuando la FSM lo autoriza
            end if;
        end if;
    end process;

end architecture Behavioral;