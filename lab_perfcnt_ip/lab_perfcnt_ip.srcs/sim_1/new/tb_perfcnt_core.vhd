library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_perfcnt_core is
end tb_perfcnt_core;

architecture Behavioral of tb_perfcnt_core is
    function smaller(a,b: integer) return integer is
    begin
        if a < b then return a; end if;
        return b;
    end function;
    constant CLK_PERIOD : time := 10 ns; -- Clock 100 MHz
    signal clk      : std_logic := '0';
    signal rst_n    : std_logic := '0';
    signal start_i  : std_logic_vector(3 downto 0) := (others => '0');
    signal stop_i   : std_logic_vector(3 downto 0) := (others => '0');
    signal clr_i    : std_logic_vector(3 downto 0) := (others => '0');
    signal running  : std_logic_vector(3 downto 0);
    signal cnt0_out, cnt1_out, cnt2_out, cnt3_out : std_logic_vector(31 downto 0);
begin
    uut: entity work.perfcnt_core
        port map (
            clk      => clk,
            rst_n    => rst_n,
            start_i  => start_i,
            stop_i   => stop_i,
            clr_i    => clr_i,
            running  => running,
            cnt0_out => cnt0_out,
            cnt1_out => cnt1_out,
            cnt2_out => cnt2_out,
            cnt3_out => cnt3_out
        );

    -- T?o xung clock 100 MHz
    clk_process: process
    begin
        clk <= '0'; wait for CLK_PERIOD/2;
        clk <= '1'; wait for CLK_PERIOD/2;
    end process;

    -- K?ch b?n ki?m tra 4 kênh

    stim_proc: process
    begin
        wait until falling_edge(clk);
        rst_n <= '1';
        start_i <= "1111";
        wait until rising_edge(clk);
        start_i <= "0000";
        for n in 1 to 40 loop
            wait until falling_edge(clk);
            if n = 10 then stop_i <= "0001";
            elsif n = 20 then stop_i <= "0010";
            elsif n = 30 then stop_i <= "0100";
            elsif n = 40 then stop_i <= "1000";
            end if;
            wait until rising_edge(clk);
            stop_i <= "0000";
            wait for 1 ns;
            assert unsigned(cnt0_out) = smaller(n,10) severity failure;
            assert unsigned(cnt1_out) = smaller(n,20) severity failure;
            assert unsigned(cnt2_out) = smaller(n,30) severity failure;
            assert unsigned(cnt3_out) = n severity failure;
        end loop;
        assert running = "0000" severity failure;
        report "PASS 100 MHz: 10 20 30 40";
        wait;
    end process;
end Behavioral;
