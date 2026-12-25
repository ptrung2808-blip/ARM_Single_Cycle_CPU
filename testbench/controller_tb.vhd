library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity controller_tb is
end controller_tb;

architecture sim of controller_tb is
    signal clk        : std_logic := '0';
    signal reset      : std_logic := '1';
    signal Instr      : std_logic_vector(31 downto 12) := (others => '0');
    signal ALUFlags   : std_logic_vector(3 downto 0) := "0000";
    signal RegSrc     : std_logic_vector(1 downto 0);
    signal RegWrite   : std_logic;
    signal ImmSrc     : std_logic_vector(1 downto 0);
    signal ALUSrc     : std_logic;
    signal ALUControl : std_logic_vector(1 downto 0);
    signal MemWrite   : std_logic;
    signal MemtoReg   : std_logic;
    signal PCSrc      : std_logic;
    signal sim_done   : boolean := false;
begin
    dut: entity work.controller
        port map (
            clk        => clk,
            reset      => reset,
            Instr      => Instr,
            ALUFlags   => ALUFlags,
            RegSrc     => RegSrc,
            RegWrite   => RegWrite,
            ImmSrc     => ImmSrc,
            ALUSrc     => ALUSrc,
            ALUControl => ALUControl,
            MemWrite   => MemWrite,
            MemtoReg   => MemtoReg,
            PCSrc      => PCSrc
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
        constant I_ADD_IMM : std_logic_vector(31 downto 12) := X"E2802";
        constant I_ADD_REG : std_logic_vector(31 downto 12) := X"E0855";
        constant I_SUB_REG : std_logic_vector(31 downto 12) := X"E04F0";
        constant I_SUBS    : std_logic_vector(31 downto 12) := X"E2544";
        constant I_AND_IMM : std_logic_vector(31 downto 12) := X"E2057";
        constant I_ORR_IMM : std_logic_vector(31 downto 12) := X"E3877";
        constant I_STR     : std_logic_vector(31 downto 12) := X"E5802";
        constant I_LDR     : std_logic_vector(31 downto 12) := X"E5936";
        constant I_B       : std_logic_vector(31 downto 12) := X"EA000";
        constant I_BEQ     : std_logic_vector(31 downto 12) := X"0A000";
        constant I_BNE     : std_logic_vector(31 downto 12) := X"1A000";
        constant I_ADD_PC  : std_logic_vector(31 downto 12) := X"E280F";
        constant I_ADDEQ   : std_logic_vector(31 downto 12) := X"02802";
        constant I_STREQ   : std_logic_vector(31 downto 12) := X"05802";
        constant I_ADDNE   : std_logic_vector(31 downto 12) := X"12802";
        constant I_ANDS    : std_logic_vector(31 downto 12) := X"E2155";
        constant I_ORRS    : std_logic_vector(31 downto 12) := X"E3955";
        constant I_SUBNE   : std_logic_vector(31 downto 12) := X"12544";
        constant I_SUBEQ   : std_logic_vector(31 downto 12) := X"02544";
        constant FLAGS_Z1  : std_logic_vector(3 downto 0) := "0100";
        constant FLAGS_Z0  : std_logic_vector(3 downto 0) := "0000";

        variable errors : integer := 0;
        variable rf     : std_logic_vector(3 downto 0);
        variable fv     : std_logic_vector(3 downto 0);

        procedure apply(i : std_logic_vector(31 downto 12);
                        f : std_logic_vector(3 downto 0)) is
        begin
            wait until falling_edge(clk);
            Instr    <= i;
            ALUFlags <= f;
            wait for 1 ns;
        end procedure;

        procedure latch is
        begin
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;

        procedure check(ok : boolean; msg : string) is
        begin
            if not ok then
                report "FAIL: " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;

        function cond_ref(c : std_logic_vector(3 downto 0);
                          f : std_logic_vector(3 downto 0)) return std_logic is
            variable n, z, cf, v : std_logic;
            variable r : boolean;
        begin
            n := f(3); z := f(2); cf := f(1); v := f(0);
            case c is
                when "0000" => r := z = '1';
                when "0001" => r := z = '0';
                when "0010" => r := cf = '1';
                when "0011" => r := cf = '0';
                when "0100" => r := n = '1';
                when "0101" => r := n = '0';
                when "0110" => r := v = '1';
                when "0111" => r := v = '0';
                when "1000" => r := cf = '1' and z = '0';
                when "1001" => r := cf = '0' or z = '1';
                when "1010" => r := n = v;
                when "1011" => r := n /= v;
                when "1100" => r := z = '0' and n = v;
                when "1101" => r := z = '1' or n /= v;
                when "1110" => r := true;
                when others => r := false;
            end case;
            if r then
                return '1';
            else
                return '0';
            end if;
        end function;

        function fstr(f : std_logic_vector(3 downto 0)) return string is
            variable s : string(1 to 4);
        begin
            for i in 0 to 3 loop
                if f(3 - i) = '1' then
                    s(i + 1) := '1';
                else
                    s(i + 1) := '0';
                end if;
            end loop;
            return s;
        end function;

        procedure read_flags(variable f : out std_logic_vector(3 downto 0)) is
        begin
            Instr <= X"4A000"; wait for 1 ns; f(3) := PCSrc;
            Instr <= X"0A000"; wait for 1 ns; f(2) := PCSrc;
            Instr <= X"2A000"; wait for 1 ns; f(1) := PCSrc;
            Instr <= X"6A000"; wait for 1 ns; f(0) := PCSrc;
        end procedure;

        procedure probe_conds(f : std_logic_vector(3 downto 0)) is
            variable c : std_logic_vector(3 downto 0);
        begin
            for k in 0 to 15 loop
                c := std_logic_vector(to_unsigned(k, 4));
                Instr <= c & X"A000";
                wait for 1 ns;
                check(PCSrc = cond_ref(c, f),
                      "condition " & integer'image(k) & " with NZCV=" & fstr(f));
            end loop;
        end procedure;
    begin
        reset <= '1';
        wait for 12 ns;
        reset <= '0';

        apply(I_BEQ, FLAGS_Z0);  check(PCSrc = '0', "after reset: BEQ must NOT be taken");
        apply(I_BNE, FLAGS_Z0);  check(PCSrc = '1', "after reset: BNE must be taken");
        apply(I_B,   FLAGS_Z0);  check(PCSrc = '1', "B (AL) must always be taken");

        apply(I_ADD_IMM, FLAGS_Z0);
        check(RegWrite = '1' and MemWrite = '0' and MemtoReg = '0' and ALUSrc = '1'
              and ALUControl = "00" and ImmSrc = "00" and PCSrc = '0',
              "ADD immediate");

        apply(I_ADD_REG, FLAGS_Z0);
        check(RegWrite = '1' and ALUSrc = '0' and ALUControl = "00" and RegSrc = "00",
              "ADD register");

        apply(I_SUB_REG, FLAGS_Z0);
        check(RegWrite = '1' and ALUSrc = '0' and ALUControl = "01",
              "SUB register");

        apply(I_AND_IMM, FLAGS_Z0);
        check(RegWrite = '1' and ALUSrc = '1' and ALUControl = "10",
              "AND immediate");

        apply(I_ORR_IMM, FLAGS_Z0);
        check(RegWrite = '1' and ALUSrc = '1' and ALUControl = "11",
              "ORR immediate");

        apply(I_STR, FLAGS_Z0);
        check(MemWrite = '1' and RegWrite = '0' and ALUSrc = '1'
              and RegSrc = "10" and ImmSrc = "01" and ALUControl = "00",
              "STR");

        apply(I_LDR, FLAGS_Z0);
        check(RegWrite = '1' and MemtoReg = '1' and MemWrite = '0' and ALUSrc = '1'
              and ImmSrc = "01" and ALUControl = "00",
              "LDR");

        apply(I_B, FLAGS_Z0);
        check(RegWrite = '0' and MemWrite = '0' and ALUSrc = '1'
              and RegSrc = "01" and ImmSrc = "10" and ALUControl = "00" and PCSrc = '1',
              "B (branch)");

        apply(I_ADD_PC, FLAGS_Z0);
        check(RegWrite = '1' and PCSrc = '1',
              "write to R15 must assert PCSrc");

        apply(I_SUBS, FLAGS_Z1);  latch;
        apply(I_BEQ,  FLAGS_Z0);  check(PCSrc = '1', "after SUBS(Z=1): BEQ must be taken");
        apply(I_BNE,  FLAGS_Z0);  check(PCSrc = '0', "after SUBS(Z=1): BNE must NOT be taken");

        apply(I_ADD_REG, FLAGS_Z0);  latch;
        apply(I_BEQ,     FLAGS_Z0);
        check(PCSrc = '1', "non-S ADD must NOT modify flags (Z must stay 1)");

        apply(I_SUBS, FLAGS_Z0);  latch;
        apply(I_BEQ,  FLAGS_Z0);  check(PCSrc = '0', "after SUBS(Z=0): BEQ must NOT be taken");
        apply(I_BNE,  FLAGS_Z0);  check(PCSrc = '1', "after SUBS(Z=0): BNE must be taken");

        apply(I_ADDEQ, FLAGS_Z0);
        check(RegWrite = '0', "ADDEQ with Z=0 must not write register");
        apply(I_STREQ, FLAGS_Z0);
        check(MemWrite = '0', "STREQ with Z=0 must not write memory");
        apply(I_ADDNE, FLAGS_Z0);
        check(RegWrite = '1', "ADDNE with Z=0 must write register");

        apply(I_SUBS, FLAGS_Z1);  latch;
        apply(I_BEQ,  FLAGS_Z0);
        check(PCSrc = '1', "precondition: Z=1 before reset");
        reset <= '1';
        wait for 1 ns;
        check(PCSrc = '0', "reset must clear flags (BEQ not taken)");
        reset <= '0';

        for k in 0 to 15 loop
            fv := std_logic_vector(to_unsigned(k, 4));
            apply(I_SUBS, fv);  latch;
            read_flags(rf);
            check(rf = fv, "flag register must store NZCV=" & fstr(fv));
            probe_conds(fv);
        end loop;

        apply(I_SUBS, "0011");  latch;
        apply(I_ANDS, "0000");  latch;
        read_flags(rf);
        check(rf = "0011", "ANDS must update N,Z only and keep C=1,V=1");

        apply(I_SUBS, "1111");  latch;
        apply(I_ANDS, "0000");  latch;
        read_flags(rf);
        check(rf = "0011", "ANDS after NZCV=1111 must clear N,Z and keep C,V");

        apply(I_SUBS, "1100");  latch;
        apply(I_ORRS, "0011");  latch;
        read_flags(rf);
        check(rf = "0000", "ORRS must update N,Z only and keep C=0,V=0");

        apply(I_SUBS, "0000");  latch;
        apply(I_ADD_IMM, "1111");  latch;
        read_flags(rf);
        check(rf = "0000", "non-S ADD must not update any flag");

        apply(I_SUBS, "0100");  latch;
        apply(I_SUBNE, "0011");  latch;
        read_flags(rf);
        check(rf = "0100", "SUBS with a failed condition must not update flags");
        apply(I_SUBEQ, "0011");  latch;
        read_flags(rf);
        check(rf = "0011", "SUBS with a passed condition must update flags");

        apply(I_SUBS, "1111");  latch;
        reset <= '1';
        wait for 1 ns;
        read_flags(rf);
        check(rf = "0000", "reset must clear all four flags");
        reset <= '0';

        if errors = 0 then
            report "CONTROLLER TESTBENCH COMPLETED: ALL TESTS PASSED!" severity note;
        else
            report "CONTROLLER TESTBENCH FAILED: " & integer'image(errors) & " error(s)" severity error;
        end if;
        sim_done <= true;
        wait;
    end process;
end sim;