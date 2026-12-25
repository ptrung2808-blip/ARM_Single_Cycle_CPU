library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu_tb is
end alu_tb;

architecture sim of alu_tb is
    signal a          : std_logic_vector(31 downto 0) := (others => '0');
    signal b          : std_logic_vector(31 downto 0) := (others => '0');
    signal ALUControl : std_logic_vector(1 downto 0)  := "00";
    signal Result     : std_logic_vector(31 downto 0);
    signal ALUFlags   : std_logic_vector(3 downto 0);
begin
    dut: entity work.alu
        port map (
            a          => a,
            b          => b,
            ALUControl => ALUControl,
            Result     => Result,
            ALUFlags   => ALUFlags
        );

    stim_proc: process
        variable errors : integer := 0;

        procedure test(a_in      : std_logic_vector(31 downto 0);
                       b_in      : std_logic_vector(31 downto 0);
                       ctrl      : std_logic_vector(1 downto 0);
                       exp_res   : std_logic_vector(31 downto 0);
                       exp_flags : std_logic_vector(3 downto 0);
                       msg       : string) is
        begin
            a          <= a_in;
            b          <= b_in;
            ALUControl <= ctrl;
            wait for 10 ns;
            if Result /= exp_res then
                report "FAIL (result): " & msg severity error;
                errors := errors + 1;
            end if;
            if ALUFlags /= exp_flags then
                report "FAIL (flags NZCV): " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;
    begin
        test(X"0000000F", X"0000000A", "00", X"00000019", "0000", "ADD 15+10");
        test(X"00000000", X"00000000", "00", X"00000000", "0100", "ADD 0+0 sets Z");
        test(X"7FFFFFFF", X"00000001", "00", X"80000000", "1001", "ADD max positive + 1 sets N and V");
        test(X"FFFFFFFF", X"00000001", "00", X"00000000", "0110", "ADD carry out sets Z and C");
        test(X"80000000", X"80000000", "00", X"00000000", "0111", "ADD negative + negative sets Z, C and V");
        test(X"FFFFFFFF", X"FFFFFFFF", "00", X"FFFFFFFE", "1010", "ADD -1 + -1 sets N and C");
        test(X"7FFFFFFF", X"7FFFFFFF", "00", X"FFFFFFFE", "1001", "ADD positive + positive overflow sets N and V");
        test(X"00000014", X"00000005", "01", X"0000000F", "0010", "SUB 20-5 sets C");
        test(X"0000000A", X"0000000A", "01", X"00000000", "0110", "SUB 10-10 sets Z and C");
        test(X"00000005", X"0000000A", "01", X"FFFFFFFB", "1000", "SUB 5-10 borrow sets N and clears C");
        test(X"80000000", X"00000001", "01", X"7FFFFFFF", "0011", "SUB min negative - 1 sets V");
        test(X"00000000", X"80000000", "01", X"80000000", "1001", "SUB 0 - min negative sets N and V");
        test(X"7FFFFFFF", X"FFFFFFFF", "01", X"80000000", "1001", "SUB positive - negative overflow sets N and V");
        test(X"00000000", X"00000001", "01", X"FFFFFFFF", "1000", "SUB 0-1 sets N and clears C");
        test(X"FF00FF00", X"0F0F0F0F", "10", X"0F000F00", "0000", "AND mask");
        test(X"F0F0F0F0", X"0F0F0F0F", "10", X"00000000", "0100", "AND zero result sets Z");
        test(X"FFFFFFFF", X"80000000", "10", X"80000000", "1000", "AND negative result sets N");
        test(X"FF000000", X"000000FF", "11", X"FF0000FF", "1000", "ORR combine");
        test(X"00000000", X"00000000", "11", X"00000000", "0100", "ORR zero result sets Z");
        test(X"00000005", X"00000003", "11", X"00000007", "0000", "ORR must keep C and V cleared");
        test(X"FFFFFFFF", X"00000001", "11", X"FFFFFFFF", "1000", "ORR negative result sets N");

        if errors = 0 then
            report "ALU TESTBENCH COMPLETED: ALL TESTS PASSED!" severity note;
        else
            report "ALU TESTBENCH FAILED: " & integer'image(errors) & " error(s)" severity error;
        end if;
        wait;
    end process;
end sim;