library ieee;
use ieee.std_logic_1164.all;

entity timer is
    generic (
        N : integer := 1000
    );
    port (
        clk, En : in std_logic;
        ST      : out std_logic
    );
end timer;

architecture arch of timer is
    signal count : integer := 0;
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if En = '1' then
                if count < N then
                    ST    <= '0';
                    count <= count + 1;
                else
                    ST    <= '1';
                    count <= 0;
                end if;
            else
                ST    <= '1';
                count <= 0;
            end if;
        end if;
    end process;

end arch;
