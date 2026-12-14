library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity branch_imm_gen is
    port (
        instru_31_25 : in  std_logic_vector(6 downto 0);
        instru_11_7  : in  std_logic_vector(4 downto 0);
        imm_b_ext    : out std_logic_vector(31 downto 0)
    );
end entity branch_imm_gen;

architecture Behavioral of branch_imm_gen is
    signal imm_13 : std_logic_vector(12 downto 0);
    signal imm_32 : signed(31 downto 0);
begin
    -- Reconstrucción del inmediato Tipo B (13 bits con bit 0 en '0')
    imm_13 <= instru_31_25(6) &          -- imm[12] (signo)
              instru_11_7(0)  &          -- imm[11]
              instru_31_25(5 downto 0) & -- imm[10:5]
              instru_11_7(4 downto 1)  & -- imm[4:1]
              '0';                       -- imm[0]

    imm_32 <= resize(signed(imm_13), 32);

    imm_b_ext <= std_logic_vector(imm_32 - 4);
end architecture Behavioral;