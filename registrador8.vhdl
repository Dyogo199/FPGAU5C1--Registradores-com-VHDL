library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity registrador8 is
    Port (
        clk : in STD_LOGIC;
        d   : in STD_LOGIC_VECTOR(7 downto 0);
        q   : out STD_LOGIC_VECTOR(7 downto 0)
    );
end entity;

architecture Behavioral of registrador8 is
    signal reg : STD_LOGIC_VECTOR(7 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            reg <= d;
        end if;
    end process;

    q <= reg;
end architecture;
