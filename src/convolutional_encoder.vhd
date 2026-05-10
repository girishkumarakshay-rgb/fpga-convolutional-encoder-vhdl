library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity convolutional_encoder is
    Port (
        clk         : in  STD_LOGIC;
        reset       : in  STD_LOGIC;
        data_in     : in  STD_LOGIC;
        valid_in    : in  STD_LOGIC;
        encoded_out : out STD_LOGIC_VECTOR(1 downto 0);
        valid_out   : out STD_LOGIC
    );
end convolutional_encoder;

architecture Behavioral of convolutional_encoder is

    signal shift_reg : STD_LOGIC_VECTOR(2 downto 0) := "000";

begin

    process(clk)
        variable next_shift : STD_LOGIC_VECTOR(2 downto 0);
        variable g1         : STD_LOGIC;
        variable g2         : STD_LOGIC;
    begin
        if rising_edge(clk) then

            if reset = '1' then
                shift_reg   <= "000";
                encoded_out <= "00";
                valid_out   <= '0';

            else
                if valid_in = '1' then

                    -- Shift register:
                    -- current bit + previous two bits
                    next_shift := data_in & shift_reg(2 downto 1);

                    -- Generator polynomials:
                    -- G1 = 111
                    -- G2 = 101
                    g1 := next_shift(2) xor next_shift(1) xor next_shift(0);
                    g2 := next_shift(2) xor next_shift(0);

                    encoded_out <= g1 & g2;
                    shift_reg   <= next_shift;
                    valid_out   <= '1';

                else
                    encoded_out <= "00";
                    valid_out   <= '0';
                end if;
            end if;
        end if;
    end process;

end Behavioral;