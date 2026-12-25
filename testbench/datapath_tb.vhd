library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity datapath_tb is
end datapath_tb;

architecture sim of datapath_tb is
    signal clk        : std_logic := '0';
    signal reset      : std_logic := '1';
    signal RegSrc     : std_logic_vector(1 downto 0) := "00";
    signal RegWrite   : std_logic := '0';
    signal ImmSrc     : std_logic_vector(1 downto 0) := "00";
    signal ALUSrc     : std_logic := '0';
    signal ALUControl : std_logic_vector(1 downto 0) := "00";
    signal MemtoReg   : std_logic := '0';
    signal PCSrc      : std_logic := '0';
    signal Instr      : std_logic_vector(31 downto 0) := (others => '0');
    signal ReadData   : std_logic_vector(31 downto 0) := (others => '0');
    signal ALUFlags   : std_logic_vector(3 downto 0);
    signal PC         : std_logic_vector(31 downto 0);
    signal ALUResult  : std_logic_vector(31 downto 0);
    signal WriteData  : std_logic_vector(31 downto 0);
    signal sim_done   : boolean := false;
begin
    dut: entity work.datapath
        port map (
            clk        => clk,
            reset      => reset,
            RegSrc     => RegSrc,
            RegWrite   => RegWrite,
            ImmSrc     => ImmSrc,
            ALUSrc     => ALUSrc,
            ALUControl => ALUControl,
            MemtoReg   => MemtoReg,
            PCSrc      => PCSrc,
            Instr      => Instr,
            ReadData   => ReadData,
            ALUFlags   => ALUFlags,
            PC         => PC,
            ALUResult  => ALUResult,
            WriteData  => WriteData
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

        function v(n : integer) return std_logic_vector is
        begin
            return std_logic_vector(to_unsigned(n, 32));
        end function;

        procedure check(ok : boolean; msg : string) is
        begin
            if not ok then
                report "FAIL: " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;

        procedure drive(i    : std_logic_vector(31 downto 0);
                        rs   : std_logic_vector(1 downto 0);
                        rw   : std_logic;
                        im   : std_logic_vector(1 downto 0);
                        asrc : std_logic;
                        ac   : std_logic_vector(1 downto 0);
                        m2r  : std_logic;
                        pcs  : std_logic) is
        begin
            wait until falling_edge(clk);
            Instr      <= i;
            RegSrc     <= rs;
            RegWrite   <= rw;
            ImmSrc     <= im;
            ALUSrc     <= asrc;
            ALUControl <= ac;
            MemtoReg   <= m2r;
            PCSrc      <= pcs;
            wait for 1 ns;
        end procedure;

        procedure commit is
        begin
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;
    begin
        reset <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;
        reset <= '0';
        check(PC = v(0), "PC must be 0 after reset");

        drive(X"E280102A", "00", '1', "00", '1', "00", '0', '0');
        check(ALUResult = v(42), "ADD R1,R0,#42: ALUResult");
        commit;
        check(PC = v(4), "PC must advance by 4 when PCSrc=0");

        drive(X"E2802007", "00", '1', "00", '1', "00", '0', '0');
        check(ALUResult = v(7), "ADD R2,R0,#7: ALUResult");
        commit;
        check(PC = v(8), "PC must be 8");

        drive(X"E0813002", "00", '1', "00", '0', "00", '0', '0');
        check(ALUResult = v(49), "ADD R3,R1,R2: ALUResult must be 42+7 (R1 and R2 written back)");
        check(WriteData = v(7), "ADD R3,R1,R2: WriteData must be R2 (RA2 = Rm)");
        commit;
        check(PC = v(12), "PC must be 12");

        drive(X"E0434001", "00", '1', "00", '0', "01", '0', '0');
        check(ALUResult = v(7), "SUB R4,R3,R1: ALUResult must be 49-42");
        check(WriteData = v(42), "SUB R4,R3,R1: WriteData must be R1");
        check(ALUFlags = "0010", "SUB R4,R3,R1: flags must be NZCV=0010");
        commit;

        drive(X"E0414001", "00", '1', "00", '0', "01", '0', '0');
        check(ALUResult = v(0), "SUB R4,R1,R1: ALUResult must be 0");
        check(ALUFlags = "0110", "SUB R4,R1,R1: flags must be NZCV=0110");
        commit;
        check(PC = v(20), "PC must be 20");

        drive(X"E203500F", "00", '1', "00", '1', "10", '0', '0');
        check(ALUResult = v(1), "AND R5,R3,#15: ALUResult must be 49 and 15");
        commit;

        drive(X"E3826030", "00", '1', "00", '1', "11", '0', '0');
        check(ALUResult = v(55), "ORR R6,R2,#0x30: ALUResult must be 7 or 48");
        commit;
        check(PC = v(28), "PC must be 28");

        drive(X"E5803040", "10", '0', "01", '1', "00", '0', '0');
        check(ALUResult = v(64), "STR R3,[R0,#64]: address must be 64");
        check(WriteData = v(49), "STR R3,[R0,#64]: WriteData must be R3 (RA2 = Rd)");
        commit;
        check(PC = v(32), "PC must be 32");

        ReadData <= X"CAFE0001";
        drive(X"E5907040", "00", '1', "01", '1', "00", '1', '0');
        check(ALUResult = v(64), "LDR R7,[R0,#64]: address must be 64");
        commit;
        check(PC = v(36), "PC must be 36");

        drive(X"E2878000", "00", '1', "00", '1', "00", '0', '0');
        check(ALUResult = X"CAFE0001", "ADD R8,R7,#0: R7 must hold ReadData (MemtoReg path)");
        commit;
        check(PC = v(40), "PC must be 40");

        drive(X"E28F9000", "00", '1', "00", '1', "00", '0', '0');
        check(ALUResult = v(48), "ADD R9,R15,#0: R15 must read PC+8");
        commit;
        check(PC = v(44), "PC must be 44");

        drive(X"EA000002", "01", '0', "10", '1', "00", '0', '1');
        check(ALUResult = v(60), "B +2: target must be PC+8+8");
        commit;
        check(PC = v(60), "B +2: PC must jump to 60");

        drive(X"EAFFFFFD", "01", '0', "10", '1', "00", '0', '1');
        check(ALUResult = v(56), "B -3: target must be PC+8-12");
        commit;
        check(PC = v(56), "B -3: PC must jump back to 56");

        drive(X"E280F040", "00", '1', "00", '1', "00", '0', '1');
        check(ALUResult = v(64), "ADD PC,R0,#0x40: ALUResult");
        commit;
        check(PC = v(64), "write to R15 must load PC with the result");

        drive(X"E28FA000", "00", '1', "00", '1', "00", '0', '0');
        check(ALUResult = v(72), "R15 must still read PC+8 after a write to R15");
        commit;

        ReadData <= X"00000100";
        drive(X"E590F040", "00", '1', "01", '1', "00", '1', '1');
        check(ALUResult = v(64), "LDR PC,[R0,#64]: address must be 64");
        commit;
        check(PC = v(256), "LDR PC,[R0,#64]: PC must load ReadData");

        reset <= '1';
        wait for 1 ns;
        check(PC = v(0), "reset must clear PC asynchronously");
        reset <= '0';

        if errors = 0 then
            report "DATAPATH TESTBENCH COMPLETED: ALL TESTS PASSED!" severity note;
        else
            report "DATAPATH TESTBENCH FAILED: " & integer'image(errors) & " error(s)" severity error;
        end if;
        sim_done <= true;
        wait;
    end process;
end sim;