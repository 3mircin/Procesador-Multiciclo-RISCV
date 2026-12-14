library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity BancoDeRegistros is
    port (
        clk : in  std_logic;
        we  : in  std_logic;                    -- Write Enable
        ad  : in  std_logic_vector(4 downto 0); -- Write Address (rd)
        di  : in  std_logic_vector(31 downto 0);-- Write Data
        a1  : in  std_logic_vector(4 downto 0); -- Read Address 1 (rs1)
        do1 : out std_logic_vector(31 downto 0);-- Read Data 1
        a2  : in  std_logic_vector(4 downto 0); -- Read Address 2 (rs2)
        do2 : out std_logic_vector(31 downto 0) -- Read Data 2
    );
end entity BancoDeRegistros;

architecture Behavioral of BancoDeRegistros is
    type REG_ARRAY is array (0 to 31) of std_logic_vector(31 downto 0);
    
    -- Inicialización limpia de todos los 32 registros a cero (0x00000000)
    signal registers : REG_ARRAY := (others => (others => '0'));

begin

    -- Lógica de Escritura Síncrona
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                -- Regla RISC-V: No se permite escribir en el registro 0 (x0)
                if ad /= "00000" then
                    registers(to_integer(unsigned(ad))) <= di;
                end if;
            end if;
        end if;
    end process;

    -- Lógica de Lectura Combinacional / Asíncrona
    do1 <= (others => '0') when a1 = "00000" else registers(to_integer(unsigned(a1)));
    do2 <= (others => '0') when a2 = "00000" else registers(to_integer(unsigned(a2)));

end architecture Behavioral;