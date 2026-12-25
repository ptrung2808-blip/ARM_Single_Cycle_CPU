library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_tb is
end top_tb;

architecture sim of top_tb is
    type reg_array is array (0 to 14) of std_logic_vector(31 downto 0);
    type mem_array is array (0 to 63) of std_logic_vector(31 downto 0);
    type itype is (I_ADD, I_SUB, I_AND, I_ORR, I_LDR, I_STR, I_B, I_OTHER);

    signal clk       : std_logic := '0';
    signal reset     : std_logic := '1';
    signal sim_done  : boolean := false;
    signal seen      : std_logic_vector(5 downto 0) := (others => '0');
    signal err_cnt   : integer := 0;

    signal PC        : std_logic_vector(31 downto 0);
    signal Instr     : std_logic_vector(31 downto 0);
    signal ALUResult : std_logic_vector(31 downto 0);
    signal WriteData : std_logic_vector(31 downto 0);
    signal DataAdr   : std_logic_vector(31 downto 0);
    signal MemWrite  : std_logic;

    signal R0  : std_logic_vector(31 downto 0) := (others => '0');
    signal R1  : std_logic_vector(31 downto 0) := (others => '0');
    signal R2  : std_logic_vector(31 downto 0) := (others => '0');
    signal R3  : std_logic_vector(31 downto 0) := (others => '0');
    signal R4  : std_logic_vector(31 downto 0) := (others => '0');
    signal R5  : std_logic_vector(31 downto 0) := (others => '0');
    signal R6  : std_logic_vector(31 downto 0) := (others => '0');
    signal R7  : std_logic_vector(31 downto 0) := (others => '0');
    signal R8  : std_logic_vector(31 downto 0) := (others => '0');
    signal R9  : std_logic_vector(31 downto 0) := (others => '0');
    signal R10 : std_logic_vector(31 downto 0) := (others => '0');
    signal R11 : std_logic_vector(31 downto 0) := (others => '0');
    signal R12 : std_logic_vector(31 downto 0) := (others => '0');
    signal R13 : std_logic_vector(31 downto 0) := (others => '0');
    signal R14 : std_logic_vector(31 downto 0) := (others => '0');

    signal FlagN : std_logic := '0';
    signal FlagZ : std_logic := '0';
    signal FlagC : std_logic := '0';
    signal FlagV : std_logic := '0';

    signal InstrType    : itype := I_OTHER;
    signal CondEx       : std_logic := '0';
    signal c_RegSrc     : std_logic_vector(1 downto 0) := "00";
    signal c_ImmSrc     : std_logic_vector(1 downto 0) := "00";
    signal c_ALUControl : std_logic_vector(1 downto 0) := "00";
    signal c_ALUSrc     : std_logic := '0';
    signal c_MemtoReg   : std_logic := '0';
    signal c_RegWrite   : std_logic := '0';
    signal c_MemWrite   : std_logic := '0';
    signal c_PCSrc      : std_logic := '0';

    signal SrcA         : std_logic_vector(31 downto 0) := (others => '0');
    signal SrcB         : std_logic_vector(31 downto 0) := (others => '0');
    signal ExtImm       : std_logic_vector(31 downto 0) := (others => '0');
    signal ExpALUResult : std_logic_vector(31 downto 0) := (others => '0');
    signal ExpWriteData : std_logic_vector(31 downto 0) := (others => '0');
    signal ReadData     : std_logic_vector(31 downto 0) := (others => '0');
    signal Result       : std_logic_vector(31 downto 0) := (others => '0');
    signal PCNext       : std_logic_vector(31 downto 0) := (others => '0');
    signal NextFlags    : std_logic_vector(3 downto 0) := (others => '0');
begin
    dut: entity work.top
        port map (
            clk       => clk,
            reset     => reset,
            PC        => PC,
            Instr     => Instr,
            ALUResult => ALUResult,
            WriteData => WriteData,
            DataAdr   => DataAdr,
            MemWrite  => MemWrite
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
    begin
        reset <= '1';
        wait for 22 ns;
        reset <= '0';
        report "Reset deasserted. Executing array-sum program..." severity note;
        wait for 500 ns;
        sim_done <= true;
        wait;
    end process;

    monitor_proc: process(clk)
        variable addr : integer;
        variable data : integer;
    begin
        if rising_edge(clk) then
            if reset = '0' and MemWrite = '1' then
                addr := to_integer(unsigned(DataAdr));
                data := to_integer(unsigned(WriteData));
                report "MemWrite: Addr=" & integer'image(addr) &
                       " Data=" & integer'image(data) severity note;

                case addr is
                    when 64 =>
                        if data = 3 then seen(0) <= '1';
                        else report "Expected DMEM[64]=3" severity error; err_cnt <= err_cnt + 1; end if;
                    when 68 =>
                        if data = 5 then seen(1) <= '1';
                        else report "Expected DMEM[68]=5" severity error; err_cnt <= err_cnt + 1; end if;
                    when 72 =>
                        if data = 7 then seen(2) <= '1';
                        else report "Expected DMEM[72]=7" severity error; err_cnt <= err_cnt + 1; end if;
                    when 76 =>
                        if data = 9 then seen(3) <= '1';
                        else report "Expected DMEM[76]=9" severity error; err_cnt <= err_cnt + 1; end if;
                    when 84 =>
                        if data = 24 then seen(4) <= '1';
                        else report "Expected DMEM[84]=24 (array sum)" severity error; err_cnt <= err_cnt + 1; end if;
                    when 88 =>
                        if data = 12 then seen(5) <= '1';
                        else report "Expected DMEM[88]=12" severity error; err_cnt <= err_cnt + 1; end if;
                    when others =>
                        report "Unexpected MemWrite to address " & integer'image(addr) severity error;
                        err_cnt <= err_cnt + 1;
                end case;
            end if;
        end if;
    end process;

    model_proc: process(clk, reset, sim_done, Instr, PC)
        variable regs     : reg_array := (others => (others => '0'));
        variable dmem     : mem_array := (others => (others => '0'));
        variable fN, fZ, fC, fV : std_logic := '0';
        variable pc_m     : unsigned(31 downto 0) := (others => '0');
        variable errors   : integer := 0;
        variable executed : integer := 0;
        variable valid    : boolean := false;

        variable e_type    : itype;
        variable e_condex  : std_logic;
        variable e_regw_r  : std_logic;
        variable e_memw_r  : std_logic;
        variable e_regw    : std_logic;
        variable e_memw    : std_logic;
        variable e_m2r     : std_logic;
        variable e_asrc    : std_logic;
        variable e_pcsrc   : std_logic;
        variable e_regsrc  : std_logic_vector(1 downto 0);
        variable e_immsrc  : std_logic_vector(1 downto 0);
        variable e_actl    : std_logic_vector(1 downto 0);
        variable e_srca    : std_logic_vector(31 downto 0);
        variable e_srcb    : std_logic_vector(31 downto 0);
        variable e_ext     : std_logic_vector(31 downto 0);
        variable e_alu     : std_logic_vector(31 downto 0);
        variable e_wd      : std_logic_vector(31 downto 0);
        variable e_rd      : std_logic_vector(31 downto 0);
        variable e_res     : std_logic_vector(31 downto 0);
        variable e_pcn     : std_logic_vector(31 downto 0);
        variable e_rdidx   : integer;
        variable n_N, n_Z, n_C, n_V : std_logic;

        function cond_ok(c : std_logic_vector(3 downto 0);
                         n, z, cf, v : std_logic) return boolean is
        begin
            case c is
                when "0000" => return z = '1';
                when "0001" => return z = '0';
                when "0010" => return cf = '1';
                when "0011" => return cf = '0';
                when "0100" => return n = '1';
                when "0101" => return n = '0';
                when "0110" => return v = '1';
                when "0111" => return v = '0';
                when "1000" => return cf = '1' and z = '0';
                when "1001" => return not (cf = '1' and z = '0');
                when "1010" => return n = v;
                when "1011" => return n /= v;
                when "1100" => return z = '0' and n = v;
                when "1101" => return not (z = '0' and n = v);
                when "1110" => return true;
                when others => return false;
            end case;
        end function;

        impure function rdreg(i : integer) return std_logic_vector is
        begin
            if i = 15 then
                return std_logic_vector(unsigned(PC) + 8);
            else
                return regs(i);
            end if;
        end function;

        procedure check(ok : boolean; msg : string) is
        begin
            if not ok then
                report "FAIL: " & msg severity error;
                errors := errors + 1;
            end if;
        end procedure;

        procedure evaluate is
            variable op       : std_logic_vector(1 downto 0);
            variable funct    : std_logic_vector(5 downto 0);
            variable cmd      : std_logic_vector(3 downto 0);
            variable rn, rd, rm : integer;
            variable a, b     : unsigned(31 downto 0);
            variable res      : unsigned(31 downto 0);
            variable sum      : unsigned(32 downto 0);
            variable arith    : boolean;
            variable setflags : boolean;
            variable branch   : boolean;
            variable cc, vv   : std_logic;
            variable off      : std_logic_vector(25 downto 0);
        begin
            op    := Instr(27 downto 26);
            funct := Instr(25 downto 20);
            cmd   := funct(4 downto 1);
            rn    := to_integer(unsigned(Instr(19 downto 16)));
            rd    := to_integer(unsigned(Instr(15 downto 12)));
            rm    := to_integer(unsigned(Instr(3 downto 0)));

            if cond_ok(Instr(31 downto 28), fN, fZ, fC, fV) then
                e_condex := '1';
            else
                e_condex := '0';
            end if;

            e_type   := I_OTHER;
            e_regsrc := "00";
            e_immsrc := "00";
            e_actl   := "00";
            e_asrc   := '0';
            e_m2r    := '0';
            e_regw_r := '0';
            e_memw_r := '0';
            e_ext    := (others => '0');
            arith    := false;
            setflags := false;
            branch   := false;

            case op is
                when "00" =>
                    e_regw_r := '1';
                    e_asrc   := funct(5);
                    e_ext    := X"000000" & Instr(7 downto 0);
                    case cmd is
                        when "0100" =>
                            e_type := I_ADD; e_actl := "00"; arith := true;
                            setflags := funct(0) = '1';
                        when "0010" =>
                            e_type := I_SUB; e_actl := "01"; arith := true;
                            setflags := funct(0) = '1';
                        when "0000" =>
                            e_type := I_AND; e_actl := "10";
                            setflags := funct(0) = '1';
                        when "1100" =>
                            e_type := I_ORR; e_actl := "11";
                            setflags := funct(0) = '1';
                        when others =>
                            e_type := I_OTHER; e_actl := "00";
                    end case;
                    e_srca := rdreg(rn);
                    if e_asrc = '1' then
                        e_srcb := e_ext;
                    else
                        e_srcb := rdreg(rm);
                    end if;
                    e_wd := rdreg(rm);
                when "01" =>
                    e_immsrc := "01";
                    e_asrc   := '1';
                    e_ext    := X"00000" & Instr(11 downto 0);
                    e_srca   := rdreg(rn);
                    e_srcb   := e_ext;
                    if funct(0) = '1' then
                        e_type := I_LDR; e_regsrc := "00"; e_regw_r := '1'; e_m2r := '1';
                        e_wd := rdreg(rm);
                    else
                        e_type := I_STR; e_regsrc := "10"; e_memw_r := '1';
                        e_wd := rdreg(rd);
                    end if;
                when "10" =>
                    e_type   := I_B;
                    e_regsrc := "01";
                    e_immsrc := "10";
                    e_asrc   := '1';
                    branch   := true;
                    off      := Instr(23 downto 0) & "00";
                    e_ext    := std_logic_vector(resize(signed(off), 32));
                    e_srca   := rdreg(15);
                    e_srcb   := e_ext;
                    e_wd     := rdreg(rm);
                when others =>
                    e_srca := (others => '0');
                    e_srcb := (others => '0');
                    e_wd   := (others => '0');
            end case;

            a := unsigned(e_srca);
            b := unsigned(e_srcb);
            cc := '0';
            vv := '0';
            case e_actl is
                when "00" =>
                    sum := ('0' & a) + ('0' & b);
                    res := sum(31 downto 0);
                    cc  := sum(32);
                    vv  := (not (a(31) xor b(31))) and (a(31) xor res(31));
                when "01" =>
                    sum := ('0' & a) + ('0' & (not b)) + 1;
                    res := sum(31 downto 0);
                    cc  := sum(32);
                    vv  := (a(31) xor b(31)) and (a(31) xor res(31));
                when "10" =>
                    res := a and b;
                when others =>
                    res := a or b;
            end case;
            e_alu := std_logic_vector(res);
            e_rd  := dmem(to_integer(res(7 downto 2)));

            n_N := fN; n_Z := fZ; n_C := fC; n_V := fV;
            if e_condex = '1' and setflags then
                n_N := res(31);
                if res = 0 then n_Z := '1'; else n_Z := '0'; end if;
                if arith then
                    n_C := cc;
                    n_V := vv;
                end if;
            end if;

            e_regw := e_regw_r and e_condex;
            e_memw := e_memw_r and e_condex;
            if e_m2r = '1' then
                e_res := e_rd;
            else
                e_res := e_alu;
            end if;
            if (rd = 15 and e_regw_r = '1') or branch then
                e_pcsrc := e_condex;
            else
                e_pcsrc := '0';
            end if;
            if e_pcsrc = '1' then
                e_pcn := e_res;
            else
                e_pcn := std_logic_vector(unsigned(PC) + 4);
            end if;
            e_rdidx := rd;
        end procedure;
    begin
        if reset = '1' then
            pc_m := (others => '0');
            fN := '0'; fZ := '0'; fC := '0'; fV := '0';
        end if;

        valid := not (Is_X(Instr) or Is_X(PC));

        if valid then
            evaluate;
        end if;

        if rising_edge(clk) and reset = '0' and valid then
            executed := executed + 1;
            check(std_logic_vector(pc_m) = PC, "PC does not match the reference model");
            check(e_type /= I_OTHER, "unsupported instruction executed");
            check(ALUResult = e_alu, "ALUResult does not match the reference model");
            check(DataAdr = e_alu, "DataAdr does not match ALUResult");
            check(WriteData = e_wd, "WriteData does not match the reference model");
            check(MemWrite = e_memw, "MemWrite does not match the reference model");

            if e_regw = '1' and e_rdidx /= 15 then
                regs(e_rdidx) := e_res;
            end if;
            if e_memw = '1' then
                dmem(to_integer(unsigned(e_alu(7 downto 2)))) := e_wd;
            end if;
            fN := n_N; fZ := n_Z; fC := n_C; fV := n_V;
            pc_m := unsigned(e_pcn);

            if valid then
                evaluate;
            end if;
        end if;

        if sim_done and sim_done'event then
            check(to_integer(pc_m) = 100, "program must end looping at address 0x64");
            check(regs(4) = X"00000000", "R4 (loop counter) must end at 0");
            check(regs(5) = X"00000018", "R5 (array sum) must be 24");
            check(regs(7) = X"0000000C", "R7 (final result) must be 12");
            check(executed > 0, "no instruction was executed");
            check(seen = "111111", "all 6 expected memory writes must occur");
            check(err_cnt = 0, "memory write monitor reported errors");
            if errors = 0 then
                report "==================================================" severity note;
                report "TOP_TB PASSED: 6/6 writes correct (Array Sum = 24, Final Result = 12), " &
                       integer'image(executed) & " cycles matched the reference model" severity note;
                report "==================================================" severity note;
            else
                report "TOP_TB FAILED: " & integer'image(errors) & " error(s)" severity error;
            end if;
        end if;

        R0  <= regs(0);  R1  <= regs(1);  R2  <= regs(2);  R3  <= regs(3);
        R4  <= regs(4);  R5  <= regs(5);  R6  <= regs(6);  R7  <= regs(7);
        R8  <= regs(8);  R9  <= regs(9);  R10 <= regs(10); R11 <= regs(11);
        R12 <= regs(12); R13 <= regs(13); R14 <= regs(14);
        FlagN <= fN; FlagZ <= fZ; FlagC <= fC; FlagV <= fV;

        if valid then
            InstrType    <= e_type;
            CondEx       <= e_condex;
            c_RegSrc     <= e_regsrc;
            c_ImmSrc     <= e_immsrc;
            c_ALUControl <= e_actl;
            c_ALUSrc     <= e_asrc;
            c_MemtoReg   <= e_m2r;
            c_RegWrite   <= e_regw;
            c_MemWrite   <= e_memw;
            c_PCSrc      <= e_pcsrc;
            SrcA         <= e_srca;
            SrcB         <= e_srcb;
            ExtImm       <= e_ext;
            ExpALUResult <= e_alu;
            ExpWriteData <= e_wd;
            ReadData     <= e_rd;
            Result       <= e_res;
            PCNext       <= e_pcn;
            NextFlags    <= n_N & n_Z & n_C & n_V;
        end if;
    end process;
end sim;