library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_convolutional_encoder is
end tb_convolutional_encoder;

architecture Simulation of tb_convolutional_encoder is

    signal clk         : STD_LOGIC := '0';
    signal reset       : STD_LOGIC := '0';
    signal data_in     : STD_LOGIC := '0';
    signal valid_in    : STD_LOGIC := '0';
    signal encoded_out : STD_LOGIC_VECTOR(1 downto 0);
    signal valid_out   : STD_LOGIC;

    constant CLK_PERIOD : time := 10 ns;

    constant input_sequence : STD_LOGIC_VECTOR(0 to 9) := "0101010101";

    type encoded_array is array (0 to 9) of STD_LOGIC_VECTOR(1 downto 0);

    constant expected_outputs : encoded_array := (
        "00",
        "11",
        "10",
        "00",
        "10",
        "00",
        "10",
        "00",
        "10",
        "00"
    );

begin

    uut: entity work.convolutional_encoder
        port map (
            clk         => clk,
            reset       => reset,
            data_in     => data_in,
            valid_in    => valid_in,
            encoded_out => encoded_out,
            valid_out   => valid_out
        );

    -- Clock generation
    clk <= not clk after CLK_PERIOD / 2;

    stimulus_process: process
    begin

        -- Reset stage
        reset    <= '1';
        valid_in <= '0';
        data_in  <= '0';
        wait for 25 ns;

        reset <= '0';
        wait for 10 ns;

        -- Send input sequence: 0101010101
        for i in 0 to 9 loop

            data_in  <= input_sequence(i);
            valid_in <= '1';

            wait until rising_edge(clk);
            wait for 1 ns;

            assert encoded_out = expected_outputs(i)
                report "Output mismatch at input bit index"
                severity error;

        end loop;

        valid_in <= '0';
        data_in  <= '0';

        wait for 30 ns;

        report "Simulation finished successfully" severity note;

        wait;

    end process;

end Simulation;