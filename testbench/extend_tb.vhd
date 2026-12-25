library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity extend_tb is
end extend_tb;

architecture sim of extend_tb is
    signal Instr  : std_logic_vector(23 downto 0) := (others => '0');
    signal ImmSrc : std_logic_vector(1 downto 0) := "00";
    signal ExtImm : std_logic_vector(31 downto 0);
begin
    dut: entity work.extend
        port map (
            Instr  => Instr,
            ImmSrc => ImmSrc,
            ExtImm => ExtImm
        );

    stim_proc: process
        variable errors : integer := 0;

        procedure test(i : std_logic_vector(23 downto 0);
                       s : std_logic_vector(1 downto 0);
                       expected : std_logic_vector(31 downto 0);
                       msg : string) is
        begin
            Instr  <= i;
            ImmSrc <= s;
            wait for 10 ns;
            if ExtImm /= expected then
                report "FAIL: " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;
    begin
        test(X"0000AB", "00", X"000000AB", "imm8: basic value");
        test(X"FFFFAB", "00", X"000000AB", "imm8: upper bits must be ignored");
        test(X"0000FF", "00", X"000000FF", "imm8: maximum value");

        test(X"000345", "01", X"00000345", "imm12: basic value");
        test(X"FFF345", "01", X"00000345", "imm12: upper bits must be ignored");
        test(X"000FFF", "01", X"00000FFF", "imm12: maximum value");

        test(X"FFFFFA", "10", X"FFFFFFE8", "imm24: negative offset (-6 * 4)");
        test(X"000006", "10", X"00000018", "imm24: positive offset (6 * 4)");

        test(X"FFFFFF", "11", X"00000000", "ImmSrc=11: must output zero");

        if errors = 0 then
            report "EXTEND TESTBENCH COMPLETED: ALL TESTS PASSED!" severity note;
        else
            report "EXTEND TESTBENCH FAILED: " & integer'image(errors) & " error(s)" severity error;
        end if;
        wait;
    end process;
end sim;