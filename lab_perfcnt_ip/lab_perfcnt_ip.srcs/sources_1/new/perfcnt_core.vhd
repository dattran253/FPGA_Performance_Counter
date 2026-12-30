library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity perfcnt_core is
    generic (
        N : integer := 32
    );
    Port (
        clk      : in  std_logic;
        rst_n    : in  std_logic;
        start_i  : in  std_logic_vector(3 downto 0);
        stop_i   : in  std_logic_vector(3 downto 0);
        clr_i    : in  std_logic_vector(3 downto 0);
        running  : out std_logic_vector(3 downto 0);
        cnt0_out : out std_logic_vector(N-1 downto 0);
        cnt1_out : out std_logic_vector(N-1 downto 0);
        cnt2_out : out std_logic_vector(N-1 downto 0);
        cnt3_out : out std_logic_vector(N-1 downto 0)
    );
end perfcnt_core;

architecture Behavioral of perfcnt_core is
    type cnt_array_t is array (0 to 3) of unsigned(N-1 downto 0);
    signal cnt_r     : cnt_array_t := (others => (others => '0'));
    signal running_r : std_logic_vector(3 downto 0) := (others => '0');
begin

    gen_ch: for i in 0 to 3 generate
        process(clk, rst_n)
        begin
            if rst_n = '0' then
                cnt_r(i)     <= (others => '0');
                running_r(i) <= '0';
            elsif rising_edge(clk) then
                if clr_i(i) = '1' then
                    cnt_r(i)     <= (others => '0');
                    running_r(i) <= '0';
                elsif stop_i(i) = '1' then
                    running_r(i) <= '0';
                elsif start_i(i) = '1' then
                    running_r(i) <= '1';
                end if;

                if running_r(i) = '1' and clr_i(i) = '0' then
                    cnt_r(i) <= cnt_r(i) + 1;
                end if;
            end if;
        end process;
    end generate;

    running  <= running_r;
    cnt0_out <= std_logic_vector(cnt_r(0));
    cnt1_out <= std_logic_vector(cnt_r(1));
    cnt2_out <= std_logic_vector(cnt_r(2));
    cnt3_out <= std_logic_vector(cnt_r(3));

end Behavioral;