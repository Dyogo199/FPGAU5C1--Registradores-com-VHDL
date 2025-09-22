library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_registrador8 is
end entity;

architecture sim of tb_registrador8 is
    signal clk : STD_LOGIC := '0';
    signal d   : STD_LOGIC_VECTOR(7 downto 0);
    signal q   : STD_LOGIC_VECTOR(7 downto 0);

    -- Instancia o registrador
    component registrador8
        Port (
            clk : in STD_LOGIC;
            d   : in STD_LOGIC_VECTOR(7 downto 0);
            q   : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

begin
    uut: registrador8 port map (clk => clk, d => d, q => q);

    -- Geração do clock
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for 10 ns;
            clk <= '1';
            wait for 10 ns;
        end loop;
    end process;

    -- Estímulos de entrada
    stim_proc: process
    begin
        d <= "00000000"; wait for 20 ns;
        d <= "10101010"; wait for 20 ns;
        d <= "11110000"; wait for 20 ns;
        d <= "00111100"; wait for 20 ns;
        d <= "11001100"; wait for 20 ns;
        wait;
    end process;
end architecture;
