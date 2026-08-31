library ieee;
use ieee.std_logic_1164.all;

entity controleur is
    port (
        clk, start, EP, TA : in std_logic;
        Mag, ET, ESig      : out std_logic
    );
end controleur;

architecture arch of controleur is
    type etat is (Standby, Working);
    signal E_present, E_futur : etat;
begin

    process(E_present, start, EP, TA)
    begin
        case E_present is

            when Standby =>
                if (start = '0' or EP = '0') then
                    E_futur <= Standby;
                    Mag     <= '0';
                    ET      <= '0';
                    ESig    <= '0';

                elsif (start = '1' and EP = '1') then
                    E_futur <= Working;
                    Mag     <= '1';
                    ET      <= '1';
                    ESig    <= '0';
                end if;

            when Working =>
                if (TA = '0' and EP = '1') then
                    E_futur <= Working;
                    Mag     <= '1';
                    ET      <= '1';
                    ESig    <= '0';

                elsif (TA = '1' or EP = '0') then
                    E_futur <= Standby;
                    Mag     <= '0';
                    ET      <= '0';
                    ESig    <= '1';
                end if;

        end case;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            E_present <= E_futur;
        end if;
    end process;

end arch;
