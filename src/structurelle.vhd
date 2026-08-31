library ieee;
use ieee.std_logic_1164.all;

entity structurelle is
    port (
        Marche, EPorte, H : in std_logic;
        Magnet, Sig       : out std_logic
    );
end structurelle;

architecture Astructurelle of structurelle is

    signal S_ET, S_T : std_logic;

    component controleur is
        port (
            clk, start, EP, TA : in std_logic;
            Mag, ET, ESig      : out std_logic
        );
    end component;

    component timer is
        generic (
            N : integer := 1000
        );
        port (
            clk, En : in std_logic;
            ST      : out std_logic
        );
    end component;

begin

    U1 : controleur
        port map (
            EP    => EPorte,
            clk   => H,
            start => Marche,
            Mag   => Magnet,
            ESig  => Sig,
            TA    => S_T,
            ET    => S_ET
        );

    U2 : timer
        generic map (1000)
        port map (
            clk => H,
            En  => S_ET,
            ST  => S_T
        );

end Astructurelle;
