library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity arm_tb is
end arm_tb;

architecture sim of arm_tb is
    signal CLK_100M : std_logic := '0';
    signal RST_BTN  : std_logic := '1';
    signal SW       : std_logic_vector(7 downto 0) := (others => '0');
    signal LEDS     : std_logic_vector(7 downto 0);
    signal sim_done : boolean := false;
begin
    dut: entity work.top_zedboard
        port map (
            CLK_100M => CLK_100M,
            RST_BTN  => RST_BTN,
            SW       => SW,
            LEDS     => LEDS
        );

    clk_proc: process
        constant CLK_PERIOD : time := 10 ns;
    begin
        while not sim_done loop
            CLK_100M <= '0'; wait for CLK_PERIOD / 2;
            CLK_100M <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
        variable errors : integer := 0;

        procedure check_mode(sel      : std_logic_vector(2 downto 0);
                             expected : std_logic_vector(7 downto 0);
                             msg      : string) is
        begin
            SW(2 downto 0) <= sel;
            wait for 15 ns; -- Đủ thời gian cho độ trễ IBUF + LUT + OBUF (~8 ns)
            if LEDS /= expected then
                report "FAIL: " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;
    begin
        -- Giữ reset 120 ns để vượt qua xung GSR 100 ns mặc định của Xilinx Post-Impl
        RST_BTN <= '1';
        wait for 120 ns;
        RST_BTN <= '0';
        report "Reset released. Running program on the ZedBoard top level..." severity note;
        wait for 450 ns;

        check_mode("000", X"8C", "SW=000 must show success flag and DMEM[88]=12 (0x8C)");
        check_mode("001", X"64", "SW=001 must show final PC 0x64");
        check_mode("010", X"FE", "SW=010 must show low byte of final instruction EAFFFFFE (0xFE)");
        check_mode("011", X"EA", "SW=011 must show high byte of final instruction EAFFFFFE (0xEA)");
        check_mode("100", X"0C", "SW=100 must show raw DMEM[88]=12 (0x0C)");
        check_mode("101", X"18", "SW=101 must show array sum DMEM[84]=24 (0x18)");
        check_mode("110", X"FF", "SW=110 must show byte 1 of final instruction (0xFF)");
        check_mode("111", X"80", "SW=111 must show status flags (0x80)");

        SW(7 downto 3) <= "10101";
        check_mode("000", X"8C", "SW[7:3] must not affect the display");
        SW(7 downto 3) <= "00000";

        -- Kiểm tra reset giữa chừng (chờ 45 ns cho bộ đồng bộ 2 FF + OBUF)
        RST_BTN <= '1';
        wait for 45 ns;
        check_mode("000", X"00", "reset must clear the success flag and data");
        check_mode("001", X"00", "reset must return PC to 0x00");
        check_mode("010", X"0F", "SW=010 must show first instruction low byte (0x0F) during reset");
        check_mode("011", X"E0", "SW=011 must show first instruction high byte (0xE0) during reset");
        check_mode("100", X"00", "reset must clear raw DMEM[88] display");
        check_mode("101", X"00", "reset must clear raw DMEM[84] display");
        check_mode("110", X"00", "SW=110 must show first instruction byte 1 (0x00) during reset");
        check_mode("111", X"00", "reset must clear status flags");

        -- Thả reset và kiểm tra chương trình chạy lại từ đầu
        RST_BTN <= '0';
        wait for 450 ns;
        check_mode("000", X"8C", "program must run again to 0x8C after reset");
        check_mode("101", X"18", "program must compute sum=24 again after reset");
        check_mode("111", X"80", "program must assert success flag again after reset");

        if errors = 0 then
            report "==================================================" severity note;
            report "ARM_TB PASSED: all 8 LED display modes and reset behave correctly" severity note;
            report "==================================================" severity note;
        else
            report "ARM_TB FAILED: " & integer'image(errors) & " error(s)" severity error;
        end if;

        sim_done <= true;
        wait;
    end process;
end sim;