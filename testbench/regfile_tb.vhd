library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity regfile_tb is
end regfile_tb;

architecture sim of regfile_tb is
    signal clk : std_logic := '0';
    signal we3 : std_logic := '0';
    signal ra1 : std_logic_vector(3 downto 0) := (others => '0');
    signal ra2 : std_logic_vector(3 downto 0) := (others => '0');
    signal wa3 : std_logic_vector(3 downto 0) := (others => '0');
    signal wd3 : std_logic_vector(31 downto 0) := (others => '0');
    signal r15 : std_logic_vector(31 downto 0) := X"00000040";
    signal rd1 : std_logic_vector(31 downto 0);
    signal rd2 : std_logic_vector(31 downto 0);
    signal sim_done : boolean := false;
begin
    dut: entity work.regfile
        port map (
            clk => clk,
            we3 => we3,
            ra1 => ra1,
            ra2 => ra2,
            wa3 => wa3,
            wd3 => wd3,
            r15 => r15,
            rd1 => rd1,
            rd2 => rd2
        );

    clk_proc: process
        constant CLK_PERIOD : time := 10 ns;
    begin
        while not sim_done loop
            clk <= '0'; wait for CLK_PERIOD / 2;
            clk <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    stim_proc: process
        variable errors : integer := 0;

        procedure check(ok : boolean; msg : string) is
        begin
            if not ok then
                report "FAIL: " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;

        procedure write_reg(addr : std_logic_vector(3 downto 0);
                            data : std_logic_vector(31 downto 0);
                            en   : std_logic) is
        begin
            wait until falling_edge(clk);
            we3 <= en;
            wa3 <= addr;
            wd3 <= data;
            wait until rising_edge(clk);
            wait for 1 ns;
            we3 <= '0';
        end procedure;

        procedure read_regs(a1 : std_logic_vector(3 downto 0);
                            a2 : std_logic_vector(3 downto 0)) is
        begin
            ra1 <= a1;
            ra2 <= a2;
            wait for 1 ns;
        end procedure;
    begin
        write_reg("0001", X"0000002A", '1');
        write_reg("0010", X"00000063", '1');
        read_regs("0001", "0010");
        check(rd1 = X"0000002A", "R1 must read 42 on port 1");
        check(rd2 = X"00000063", "R2 must read 99 on port 2");

        read_regs("0010", "0001");
        check(rd1 = X"00000063", "R2 must read 99 on port 1");
        check(rd2 = X"0000002A", "R1 must read 42 on port 2");

        read_regs("0001", "0001");
        check(rd1 = X"0000002A" and rd2 = X"0000002A", "same register on both ports");

        read_regs("1111", "1111");
        check(rd1 = r15, "R15 on port 1 must return r15 input");
        check(rd2 = r15, "R15 on port 2 must return r15 input");

        r15 <= X"00000080";
        wait for 1 ns;
        check(rd1 = X"00000080" and rd2 = X"00000080", "R15 must follow r15 input");

        write_reg("1111", X"DEADBEEF", '1');
        read_regs("1111", "0001");
        check(rd1 = X"00000080", "write to R15 must be ignored");
        check(rd2 = X"0000002A", "write to R15 must not disturb other registers");

        write_reg("0001", X"0000AAAA", '0');
        read_regs("0001", "0010");
        check(rd1 = X"0000002A", "write with we3=0 must not change R1");

        write_reg("0000", X"00000007", '1');
        write_reg("1110", X"0000000E", '1');
        read_regs("0000", "1110");
        check(rd1 = X"00000007", "R0 must be writable");
        check(rd2 = X"0000000E", "R14 must be writable");

        read_regs("0001", "0010");
        check(rd1 = X"0000002A" and rd2 = X"00000063", "writes must not disturb other registers");

        wait until falling_edge(clk);
        we3 <= '1';
        wa3 <= "0011";
        wd3 <= X"12345678";
        read_regs("0011", "0011");
        check(rd1 = X"00000000", "write must not take effect before the rising edge");
        wait until rising_edge(clk);
        wait for 1 ns;
        we3 <= '0';
        check(rd1 = X"12345678" and rd2 = X"12345678", "write must take effect after the rising edge");

        read_regs("0001", "0010");
        check(rd1 = X"0000002A", "read must be asynchronous on port 1");
        read_regs("0010", "0001");
        check(rd1 = X"00000063", "read must be asynchronous after address change");

        if errors = 0 then
            report "REGFILE TESTBENCH COMPLETED: ALL TESTS PASSED!" severity note;
        else
            report "REGFILE TESTBENCH FAILED: " & integer'image(errors) & " error(s)" severity error;
        end if;
        sim_done <= true;
        wait;
    end process;
end sim;