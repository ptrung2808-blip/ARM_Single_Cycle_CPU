# BÁO CÁO ĐỒ ÁN: THIẾT KẾ VÀ THỰC HIỆN BỘ VI XỬ LÝ ARM ĐƠN CHU KỲ

**Học phần:** Thiết kế hệ thống số / Vi xử lý  
**Phiên bản:** Ver 1.0 — Tháng 12/2026

| Mục | Họ và tên | Mã SV | Đóng góp |
|---|---|---|---|
| **Thành viên 1** | `[Điền họ tên]` | `[Điền MSSV]` | `[Điền đóng góp]` |
| **Thành viên 2** | `[Điền họ tên]` | `[Điền MSSV]` | `[Điền đóng góp]` |
| **Repo** | `[Điền link GitHub / Google Drive — Chia sẻ tới email: kiemhung@vnu.edu.vn]` |||

---

## Tóm tắt

Báo cáo trình bày quy trình thiết kế, mô phỏng kiểm chứng và triển khai trên FPGA một bộ vi xử lý **ARM 32-bit đơn chu kỳ (Single-Cycle)**, được mô hình hóa ở mức RTL bằng ngôn ngữ **VHDL** trên công cụ **Xilinx Vivado v2022.2**. Bộ xử lý hỗ trợ tập lệnh cơ bản gồm `ADD`, `SUB`, `AND`, `ORR` (toán hạng thanh ghi hoặc hằng số tức thời 8-bit, có hoặc không cập nhật cờ với bit `S` như `SUBS`), `LDR`/`STR` (độ lệch tức thời dương 12-bit) và `B` (nhảy tương đối theo `PC` với 14 mã điều kiện của ARM như `BEQ`, `BNE` và `AL`). Thiết kế gồm hai phân hệ chính là đường dữ liệu (`datapath`) và khối điều khiển (`controller`: `main_decoder`, `alu_decoder`, `pc_logic`), kết nối với bộ nhớ lệnh (`imem`) và bộ nhớ dữ liệu (`dmem`) trong mô-đun `top`, rồi được bọc bởi `top_zedboard` để giao tiếp nút nhấn, công tắc và đèn LED trên bo mạch **ZedBoard (Zynq-7000 `xc7z020clg484-1`)**. Hệ thống được kiểm chứng phân cấp từ 5 testbench đơn vị, testbench hệ thống `top_tb` đối chiếu mô hình tham chiếu (đạt 50/50 chu kỳ và 6/6 lần ghi `dmem`), đến mô phỏng định thời sau thực thi `arm_tb` ở 100 MHz (đạt `ARM_TB PASSED` trên cả 8 chế độ công tắc `SW[2:0]` và chức năng Reset). Sau khi đặt và đi dây trên `xc7z020clg484-1`, thiết kế sử dụng **318 Slice LUTs (0,60%)**, **52 Flip-Flops (0,05%)**, không dùng BRAM hay DSP, đáp ứng ràng buộc chu kỳ 10 ns (**WNS = +0,432 ns**, $f_{\max} \approx \mathbf{104,52\text{ MHz}}$) và không có lỗi DRC.

**Từ khóa:** bộ vi xử lý đơn chu kỳ, ARM, VHDL, datapath, khối điều khiển, FPGA, ZedBoard, Vivado, phân tích thời gian.

---

## Document History

| Version | Time | Revised by | Description |
|---|---|---|---|
| V0.1 | 16/11/2026 | Nguyễn Kiêm Hùng | Original Version (Mẫu báo cáo) |
| V0.2 | 22/12/2026 | `[Tên thành viên nhóm]` | Hoàn thiện nội dung thiết kế RTL, phân tích chi tiết mô phỏng, tổng hợp FPGA và quy trình kiểm thử ZedBoard |

---

## 1. Giới thiệu

### 1.1. Đặt vấn đề
Bộ vi xử lý là bài toán tổng hợp đầy đủ nhất cho quy trình thiết kế vi mạch số: từ đặc tả tập lệnh (ISA), mô hình hóa mức RTL, mô phỏng chức năng, tổng hợp logic, phân tích thời gian tĩnh cho đến nạp và kiểm chứng trên phần cứng thực tế. Kiến trúc **đơn chu kỳ (Single-Cycle)** — trong đó mỗi lệnh hoàn thành trọn vẹn trong một chu kỳ xung nhịp ($CPI = 1$) — có ưu điểm là đường dữ liệu và khối điều khiển tách bạch rõ ràng, mỗi tín hiệu điều khiển tương ứng trực tiếp với một bộ đa hợp hoặc một tín hiệu cho phép ghi trên sơ đồ nguyên lý, giúp đối chiếu trực tiếp với lý thuyết kiến trúc máy tính.

### 1.2. Mục tiêu
- Mô hình hóa ở mức RTL bằng VHDL một bộ vi xử lý ARM 32-bit đơn chu kỳ thực hiện tối thiểu 7 lệnh: `ADD`, `SUB`, `AND`, `ORR` (toán hạng thanh ghi hoặc hằng số tức thời, không dịch bit), `LDR`, `STR` (độ lệch tức thời dương) và `B` (hỗ trợ các mã điều kiện).
- Viết chương trình hợp ngữ kiểm thử (`test.s`), biên dịch sang mã máy hex (`memfile.dat`) và nạp vào bộ nhớ lệnh (`imem.vhd`).
- Kiểm chứng bằng mô phỏng chức năng (**Behavioral Simulation**) và mô phỏng định thời sau thực thi (**Post-Implementation Timing Simulation**) trên Vivado Simulator.
- Tổng hợp, đặt và đi dây trên chip `xc7z020clg484-1` (ZedBoard) bằng Xilinx Vivado v2022.2; phân tích chi tiết tài nguyên phần cứng sử dụng, đường găng thời gian và tần số hoạt động tối đa.
- Tạo bitstream và kiểm thử trực tiếp trên bo mạch ZedBoard thông qua nút nhấn `BTNC`, công tắc `SW[2:0]` và 8 đèn `LEDS[7:0]` (chi tiết kiến trúc xem Hình 1 ở Mục 3).

### 1.3. Quy trình thực hiện và nội dung báo cáo
Công việc được triển khai theo 7 bước nối tiếp từ a) đến g); Bảng 1 tóm tắt kết quả từng bước và vị trí tương ứng trong báo cáo.

**Bảng 1. Các bước thực hiện và vị trí trong báo cáo.**

| Bước | Kết quả đạt được | Vị trí |
|---|---|---|
| a) Phân tích kiến trúc, tập lệnh | Tập lệnh con hỗ trợ, giao diện vào/ra, sơ đồ khối Datapath và Control Unit | Mục 2, Mục 3 |
| b) Mô hình hóa RTL (VHDL) | 15 tệp VHDL: Datapath, Control Unit, lõi `arm`, hệ thống `top`, mô-đun bo mạch `top_zedboard` | Mục 4 |
| c) Chương trình hợp ngữ kiểm thử | Chương trình `test.s` (26 lệnh) và mã máy `memfile.dat` nạp vào `imem.vhd` | Mục 5 |
| d) Mô phỏng chức năng | 5 unit testbench, `top_tb` (50/50 chu kỳ khớp mô hình tham chiếu) và `arm_tb` | Mục 6.1, 6.2 |
| e) Tổng hợp và thực thi | Netlist sau đi dây, báo cáo tài nguyên (318 LUTs, 52 FFs), ràng buộc chân `zedboard.xdc` | Mục 7.1, 7.2, 2.3 |
| f) Phân tích thời gian, mô phỏng định thời | Đạt chuẩn 100 MHz (`WNS = +0,432 ns`, $f_{\max} \approx 104,52\text{ MHz}$); `arm_tb` timing sim PASS | Mục 7.3, 6.3 |
| g) Bitstream & kiểm thử ZedBoard | Quy trình nạp bitstream và bảng đối chiếu 6 bước kiểm tra đèn LED | Mục 7.5 |

---

## 2. Yêu cầu

### 2.1. Yêu cầu đối với thiết kế
Hệ thống cần xây dựng một bộ vi xử lý ARM đơn chu kỳ hoàn chỉnh gồm:
- **Đường dữ liệu (`datapath`):** Thanh ghi `PC`, bộ cộng `PC+4` và `PC+8`, tập 15 thanh ghi 32-bit (`R0`–`R14`) cùng cơ chế đọc `R15` trả về `PC+8`, khối `ALU` 32-bit xuất 4 cờ `(N, Z, C, V)`, khối mở rộng hằng số (`extend`) 8/12/24-bit, và các bộ đa hợp `2:1`.
- **Khối điều khiển (`controller`):** Bộ giải mã chính (`main_decoder`), bộ giải mã ALU (`alu_decoder`) và khối kiểm tra điều kiện/điều khiển PC (`pc_logic`).
- **Bộ nhớ & giao tiếp bo mạch:** Bộ nhớ lệnh `imem`, bộ nhớ dữ liệu `dmem` ghép trong `top.vhd`, và mạch giao tiếp `top_zedboard.vhd` cho phép chạy ở 100 MHz và quan sát kết quả trên LED.

**Bảng 2. Tập lệnh con được hỗ trợ.**

| Nhóm | Lệnh | Ghi chú |
|---|---|---|
| Xử lý dữ liệu | `ADD`, `SUB`, `AND`, `ORR` | `Src2` là thanh ghi (`Rm`) hoặc hằng số tức thời 8-bit (`Imm8`, không dịch bit). Bit `S` tùy chọn (`SUBS`, `ADDS`...) cập nhật `N, Z, C, V` (số học) hoặc `N, Z` (logic). |
| Bộ nhớ | `LDR`, `STR` | Thanh ghi cơ sở `Rn` cộng độ lệch tức thời dương 12-bit (`Imm12`), truy cập từ 32-bit theo địa chỉ word `a(7 downto 2)`. |
| Nhảy | `B` | Nhảy tương đối theo `PC`, độ lệch có dấu 24-bit dịch trái 2 bit. Hỗ trợ đầy đủ 14 mã điều kiện (`EQ`, `NE`, `CS`, `CC`, `MI`, `PL`, `VS`, `VC`, `HI`, `LS`, `GE`, `LT`, `GT`, `LE`) và `AL`. |

### 2.2. Yêu cầu kết quả phải đạt
- **Mã nguồn RTL & Sơ đồ nguyên lý:** Cấu trúc mô-đun rõ ràng (phân cấp, mô-đun hóa, tính đều đặn); trích xuất được RTL Schematic từ Vivado.
- **Mô phỏng chức năng & định thời:** Dạng sóng `top_tb` thể hiện rõ `PC`, `Instr`, các thanh ghi, `ALUResult`, `WriteData`, `MemWrite`; mô phỏng định thời sau thực thi (`Post-Implementation Timing Simulation`) không lỗi setup/hold.
- **Báo cáo tài nguyên & hiệu năng:** Thống kê `LUTs` (trên 53.200), `FFs` (trên 106.400), `IOBs` (trên 200), `BRAM`, `DSP`, đường găng thời gian, $T_{\min}$ và $f_{\max} = 1/T_{\min}$.
- **Thực thi trên ZedBoard:** Tạo được tệp `.bit` không lỗi DRC và kiểm chứng được kết quả thực thi qua công tắc và đèn LED.

### 2.3. Định nghĩa giao diện vào/ra
Thiết kế phân chia thành 3 lớp từ trong ra ngoài: `arm.vhd` (lõi CPU), `top.vhd` (lõi CPU + `imem` + `dmem`), và `top_zedboard.vhd` (giao tiếp vật lý trên ZedBoard).

**Bảng 3. Các cổng giao tiếp của lõi `arm` (`rtl/arm.vhd`).**

| TT | Cổng | Hướng | Độ rộng | Ý nghĩa |
|---|---|---|---|---|
| 1 | `clk` | `in` | 1 | Xung nhịp hệ thống, tích cực cạnh lên. |
| 2 | `reset` | `in` | 1 | Reset bất đồng bộ mức cao: xóa `PC` và thanh ghi cờ `Flags` về `0`. |
| 3 | `PC` | `out` | 32 | Địa chỉ byte của lệnh hiện tại gửi tới `imem`. |
| 4 | `Instr` | `in` | 32 | Từ lệnh 32-bit đọc tổ hợp từ `imem` tại địa chỉ `PC`. |
| 5 | `MemWrite` | `out` | 1 | Cho phép ghi `dmem` (tích cực khi lệnh `STR` thỏa điều kiện `CondEx`). |
| 6 | `ALUResult` | `out` | 32 | Kết quả từ `alu`; đóng vai trò địa chỉ byte `DataAdr` cho `LDR`/`STR`. |
| 7 | `WriteData` | `out` | 32 | Dữ liệu ghi 32-bit từ cổng đọc 2 của `regfile` gửi tới `dmem`. |
| 8 | `ReadData` | `in` | 32 | Dữ liệu 32-bit đọc tổ hợp từ `dmem` tại `DataAdr` cho lệnh `LDR`. |

**Bảng 4. Các cổng giao tiếp của mô-đun `top` (`rtl/top.vhd`).**

| TT | Cổng | Hướng | Độ rộng | Ý nghĩa |
|---|---|---|---|---|
| 1 | `clk`, `reset` | `in` | 1 | Xung nhịp và tín hiệu reset cho toàn hệ thống `arm + imem + dmem`. |
| 2 | `PC`, `Instr` | `out` | 32 | Xuất địa chỉ lệnh và mã lệnh đang thực thi để giám sát/gỡ lỗi. |
| 3 | `ALUResult`, `DataAdr` | `out` | 32 | Kết quả ALU / địa chỉ truy xuất bộ nhớ dữ liệu. |
| 4 | `WriteData`, `MemWrite` | `out` | 32, 1 | Dữ liệu ghi và cờ cho phép ghi `dmem` đưa ra lớp bo mạch. |

**Bảng 5. Mô-đun `top_zedboard`: cổng và gán chân trong `constraint/zedboard.xdc`.**

| TT | Cổng | Hướng | Độ rộng | Chuẩn điện áp & Chân FPGA | Ý nghĩa |
|---|---|---|---|---|---|
| 1 | `CLK_100M` | `in` | 1 | `LVCMOS33` — `Y9` | Xung nhịp 100 MHz (`create_clock -period 10.000`). |
| 2 | `RST_BTN` | `in` | 1 | `LVCMOS18` — `P16` | Nút nhấn giữa `BTNC` làm Reset (qua bộ đồng bộ 2 FF, đặt `set_false_path`). |
| 3 | `SW[2:0]` | `in` | 3 | `LVCMOS18` — `F22, G22, H22` | 3 công tắc chọn 1 trong 5 chế độ hiển thị giá trị CPU ra LED. |
| 4 | `SW[7:3]` | `in` | 5 | `LVCMOS18` — `F21, H19, H18, H17, M15` | 5 công tắc dự phòng (không làm thay đổi đầu ra `LEDS`). |
| 5 | `LEDS[7:0]` | `out` | 8 | `LVCMOS33` — `T22, T21, U22, U21, V22, W22, U19, U14` | 8 đèn LED (`LD0..LD7`) hiển thị cờ hoàn thành, giá trị `DMEM[88]`, `PC` hoặc byte lệnh `Instr`. |

*(Giải thích thiết kế XDC: Trên ZedBoard, 8 LED thuộc bank 33 có điện áp cố định `3,3 V` nên dùng `LVCMOS33`; nút nhấn thuộc bank 34 và công tắc thuộc bank 35 sử dụng nguồn `Vadj = 1,8 V` theo jumper `J18` nên khai báo `LVCMOS18` để ngưỡng logic mức cao khớp phần cứng.)*

---

## 3. Sơ đồ khối vi xử lý

Kiến trúc lõi `arm` (`rtl/arm.vhd`) bám sát sơ đồ vi xử lý ARM đơn chu kỳ chuẩn (Bài giảng 9 — *Microarchitecture*), tách bạch hai khối `controller` và `datapath`:
- **Nhận lệnh (Fetch):** `PC` đánh địa chỉ byte cho `imem` (đọc tổ hợp theo `PC(7:2)`). Bộ đa hợp `pcmux` chọn `PC+4` cho lệnh tuần tự hoặc `Result` khi `PCSrc = '1'` (lệnh nhảy `B` thỏa điều kiện hoặc lệnh ghi trực tiếp vào `R15`).
- **Đọc thanh ghi (Decode & Register Read):** `RegSrc(0)` chọn `Rn` (`Instr(19:16)`) hoặc `R15` (ép về `0xF` khi thực hiện lệnh nhảy `B` để tính địa chỉ đích `PC+8 + ExtImm`). `RegSrc(1)` chọn `Rm` (`Instr(3:0)`) hoặc `Rd` (`Instr(15:12)`) khi thực hiện `STR`.
- **Thực thi (Execute):** `ALUSrc` chọn `WriteData` (từ `rd2`) hoặc `ExtImm` làm toán hạng `SrcB` cho `alu`. `ALUControl` chọn phép toán `ADD`/`SUB`/`AND`/`ORR` và xuất 4 cờ `ALUFlags(N, Z, C, V)` gửi về `pc_logic`.
- **Truy xuất bộ nhớ & ghi lại (Memory & Write-back):** `ALUResult` đồng thời đóng vai trò địa chỉ byte `DataAdr` cho `dmem`; `MemtoReg` chọn `ReadData` (với `LDR`) hoặc `ALUResult` làm `Result` ghi vào `regfile` ở cạnh lên clock kế tiếp.

> `[Chèn Hình 1: Kiến trúc bộ vi xử lý ARM đơn chu kỳ (từ Lecture 9)]`

**Phân tích chi tiết luồng điều khiển và dữ liệu trên Hình 1:**
- **Khối điều khiển (`Control Unit` — `controller.vhd`):** Nhận trực tiếp các trường bit của lệnh `Instr` gồm `Cond` (`31:28`), `Op` (`27:26`), `Funct` (`25:20`), `Rd` (`15:12`) cùng phản hồi cờ `ALUFlags` (`N, Z, C, V`) từ `ALU`. Từ đó xuất 8 tín hiệu điều khiển (`PCSrc`, `MemtoReg`, `MemWrite`, `ALUControl`, `ALUSrc`, `ImmSrc`, `RegWrite`, `RegSrc`) để điều phối đồng thời toàn bộ đường dữ liệu trong 1 chu kỳ.
- **Tập thanh ghi & `R15` (`PCPlus8`):** `Register File` nhận `PCPlus8` ở ngõ vào `R15` giúp lệnh `SUB R0, R15, R15` tạo `0` và lệnh nhảy `B` tính đúng địa chỉ đích `PC + 8 + ExtImm` mà không cần thêm bộ cộng riêng.
- **Đường hồi tiếp `Result`:** Ngõ ra `Result` (chọn giữa `ALUResult` và `ReadData` qua `MemtoReg`) vừa nối về cổng ghi `WD3` của `Register File`, vừa vòng lại bộ đa hợp `PC'` để hỗ trợ cả lệnh nhảy và lệnh ghi trực tiếp vào `R15`.

---

## 4. Mô hình hóa mức RTL bằng VHDL

Thiết kế tuân thủ nguyên tắc **phân cấp (Hierarchy)**, **mô-đun hóa (Modularity)** và **tính đều đặn (Regularity)**. Hệ thống phân cấp từ trên xuống gồm: `top_zedboard` $\rightarrow$ `top` $\rightarrow$ `arm` $\rightarrow$ (`controller`, `datapath`). Danh sách đầy đủ 15 tệp RTL nằm trong Bảng 6.

**Bảng 6. Các mô-đun VHDL trong thư mục `rtl/`.**

| TT | Tệp VHDL | Thực thể | Vai trò |
|---|---|---|---|
| 1 | `pc.vhd` | `pc` | Thanh ghi `PC` 32-bit, reset bất đồng bộ về `0x00000000`. |
| 2 | `mux.vhd` | `mux` | Bộ đa hợp `2:1` tổng quát hóa theo `generic WIDTH`. |
| 3 | `extend.vhd` | `extend` | Mở rộng hằng số `Imm8` (8-bit), `Imm12` (12-bit), `Imm24` (24-bit có dấu $\times 4$). |
| 4 | `regfile.vhd` | `regfile` | 15 thanh ghi `R0`–`R14` ghi đồng bộ, 2 cổng đọc tổ hợp, đọc `R15` trả về `PC+8`. |
| 5 | `alu.vhd` | `alu` | Bộ tính toán 32-bit (`ADD`, `SUB`, `AND`, `ORR`) và sinh 4 cờ `N, Z, C, V`. |
| 6 | `main_decoder.vhd` | `main_decoder` | Bộ giải mã chính: `Op`, `Funct` $\rightarrow$ các tín hiệu điều khiển đường dữ liệu. |
| 7 | `alu_decoder.vhd` | `alu_decoder` | Bộ giải mã ALU: `ALUOp`, `Funct(4:0)` $\rightarrow$ `ALUControl`, `FlagW`. |
| 8 | `pc_logic.vhd` | `pc_logic` | Lưu thanh ghi cờ `Flags(3:0)`, kiểm tra 14 mã `Cond`, sinh `PCSrc`, `RegWrite`, `MemWrite`. |
| 9 | `controller.vhd` | `controller` | Khối điều khiển = `main_decoder` + `alu_decoder` + `pc_logic`. |
| 10 | `datapath.vhd` | `datapath` | Ghép nối `pc`, `PCPlus4`, `PCPlus8`, `regfile`, `extend`, `alu` và 5 bộ `mux`. |
| 11 | `arm.vhd` | `arm` | Lõi vi xử lý ARM hoàn chỉnh (`controller` + `datapath`). |
| 12 | `imem.vhd` | `imem` | ROM lệnh 64 từ 32-bit (`0..63`), đọc tổ hợp, chứa sẵn mã máy của `test.s`. |
| 13 | `dmem.vhd` | `dmem` | RAM dữ liệu 64 từ 32-bit (`0..63`), ghi đồng bộ, đọc tổ hợp. |
| 14 | `top.vhd` | `top` | Hệ thống hoàn chỉnh: `arm` + `imem` + `dmem`. |
| 15 | `top_zedboard.vhd` | `top_zedboard` | Giao tiếp ZedBoard: đồng bộ `RST_BTN`, `BUFG` 100 MHz, chốt `DMEM[88]`, MUX `LEDS`. |

### 4.1. Mô hình máy trạng thái FSMD
Vì bộ xử lý hoạt động theo kiến trúc **đơn chu kỳ**, toàn bộ 5 công đoạn *Fetch $\rightarrow$ Decode $\rightarrow$ Execute $\rightarrow$ Memory $\rightarrow$ Write-back* hoàn tất trong cùng 1 chu kỳ xung nhịp. Do đó, máy trạng thái FSMD chỉ có một trạng thái thực thi duy nhất `S0 (EXEC)`:
- **Trạng thái lưu trữ:** $S = (\text{PC}, \text{Flags}[3:0], \text{R0..R14}, \text{DMEM}[0..63])$.
- **Khi `reset = '1'`:** Đưa `PC <= 0x00000000` và `Flags <= "0000"` bất đồng bộ.
- **Tại mỗi cạnh lên `clk` khi `reset = '0'`:**
  - `PC <= Result` nếu `PCSrc = '1'`, ngược lại `PC <= PC + 4`.
  - `R[Rd] <= Result` nếu `RegWrite = '1'` (với `Rd < 15`).
  - `DMEM[ALUResult(7:2)] <= WriteData` nếu `MemWrite = '1'`.
  - `Flags(3:2) <= ALUFlags(3:2)` (cờ `N, Z`) nếu `FlagWrite(1) = '1'`; `Flags(1:0) <= ALUFlags(1:0)` (cờ `C, V`) nếu `FlagWrite(0) = '1'`.

> `[Chèn Hình 2: Mô hình máy FSMD]`

### 4.2. Đơn vị xử lý dữ liệu (`datapath.vhd`)
Đơn vị xử lý dữ liệu kết nối các khối con theo đúng sơ đồ kiến trúc:
- **Bộ đếm chương trình & quy ước `PC+8`:** `pcreg` lưu `PC`; `PCPlus4` và `PCPlus8` được tính liên tục bằng phép cộng không dấu. Theo quy ước đường ống 3 tầng cổ điển của kiến trúc ARM, khi một lệnh đọc thanh ghi `R15` (mã `"1111"`), giá trị trả về là `PC + 8`. Thiết kế giữ nguyên quy ước này để lệnh `SUB R0, R15, R15` tạo ra `0` và lệnh nhảy `B` tính đúng địa chỉ đích `PC + 8 + (Imm24 << 2)`.
- **Tập thanh ghi (`regfile.vhd`):** Mảng `0 to 14` thanh ghi 32-bit; hai cổng `rd1`, `rd2` đọc tổ hợp; khi `ra1 = X"F"` hoặc `ra2 = X"F"` trả về `r15` (`PCPlus8`). Khi ghi (`we3 = '1'`), chỉ ghi nếu `wa3 < 15` (việc ghi vào `R15` được chuyển thành cập nhật `PC` qua `PCSrc`).
- **Khối mở rộng hằng số (`extend.vhd`):**
  - `ImmSrc = "00"`: `X"000000" & Instr(7 downto 0)` (Data Processing Immediate 8-bit).
  - `ImmSrc = "01"`: `X"00000" & Instr(11 downto 0)` (`LDR`, `STR` offset dương 12-bit).
  - `ImmSrc = "10"`: `(31 downto 26 => Instr(23)) & Instr(23 downto 0) & "00"` (Branch 24-bit bù 2 mở rộng dấu, dịch trái 2 bit).
- **Khối ALU (`alu.vhd`):** Thực hiện phép cộng/trừ trên **33 bit** (`unsigned('0' & a) + unsigned('0' & b_eff) + cin`, trong đó `b_eff = not b` và `cin = '1'` khi `ALUControl(0) = '1'`) để tính chính xác bit nhớ `C = sum(32)` theo quy ước ARM (không có mượn khi trừ thì `C = 1`). Cờ `N = res_int(31)`, `Z = '1'` khi `res_int = 0`, `V` phát hiện tràn số có dấu; với phép logic (`ALUControl(1) = '1'`), `C` và `V` xuất `0`.

> `[Chèn Hình 3: Cấu trúc của đơn vị xử lý dữ liệu Datapath (Schematic từ Vivado)]`

### 4.3. Đơn vị điều khiển (`controller.vhd`)

#### 4.3.1. Mã hóa lệnh
Bộ giải mã sử dụng các trường bit `Cond = Instr(31:28)`, `Op = Instr(27:26)`, `Funct = Instr(25:20)` và `Rd = Instr(15:12)`.

**Bảng 7. Ba dạng lệnh 32-bit của tập lệnh con.**

| Dạng lệnh | 31:28 | 27:26 (`Op`) | 25 (`I`) | 24:21 / 24:20 | 19:16 | 15:12 | 11:0 / 23:0 | Bit 20 (`S/L`) |
|---|---|---|---|---|---|---|---|---|
| Xử lý dữ liệu | `Cond` | `00` | `I` | `Cmd` (4-bit) | `Rn` | `Rd` | `Rm` hoặc `Imm8` | `S` (1 = cập nhật cờ) |
| Bộ nhớ (`LDR`/`STR`) | `Cond` | `01` | `0` | `P U B W` | `Rn` | `Rd` | `Imm12` (offset dương) | `L` (1 = `LDR`, 0 = `STR`) |
| Nhảy (`B`) | `Cond` | `10` | `1` | `L` (bỏ qua) | `Imm24` (bit 23:0, độ lệch có dấu tính theo từ) ||| — |

#### 4.3.2. Bộ giải mã chính (`main_decoder.vhd`)

**Bảng 8. Bảng chân trị của bộ giải mã chính (`main_decoder`).**

| Loại lệnh | `Op` | `Funct[5]` | `Funct[0]` | `RegSrc` | `ImmSrc` | `ALUSrc` | `MemtoReg` | `RegW` | `MemW` | `Branch` | `ALUOp` |
|---|---|---|---|---|---|---|---|---|---|---|---|
| DP Register | `00` | `0` | `x` | `00` (`RA1=Rn, RA2=Rm`) | `00` | `0` | `0` | `1` | `0` | `0` | `1` |
| DP Immediate | `00` | `1` | `x` | `00` (`RA1=Rn`) | `00` | `1` | `0` | `1` | `0` | `0` | `1` |
| `STR` | `01` | `x` | `0` | `10` (`RA2=Rd`) | `01` | `1` | `0` | `0` | `1` | `0` | `0` |
| `LDR` | `01` | `x` | `1` | `00` (`RA1=Rn`) | `01` | `1` | `1` | `1` | `0` | `0` | `0` |
| Branch (`B`) | `10` | `x` | `x` | `01` (`RA1=R15`) | `10` | `1` | `0` | `0` | `0` | `1` | `0` |

#### 4.3.3. Bộ giải mã ALU (`alu_decoder.vhd`)

**Bảng 9. Bảng chân trị của bộ giải mã ALU (`alu_decoder`).**

| `ALUOp` | `Funct(4:1)` (`Cmd`) | `Funct(0)` (`S`) | Phép toán | `ALUControl` | `FlagW` (`NZ, CV`) |
|---|---|---|---|---|---|
| `0` | `xxxx` | `x` | Cộng (`LDR`/`STR`/`B`) | `00` | `00` |
| `1` | `0100` | `0` / `1` | `ADD` / `ADDS` | `00` | `00` / `11` |
| `1` | `0010` | `0` / `1` | `SUB` / `SUBS` | `01` | `00` / `11` |
| `1` | `0000` | `0` / `1` | `AND` / `ANDS` | `10` | `00` / `10` |
| `1` | `1100` | `0` / `1` | `ORR` / `ORRS` | `11` | `00` / `10` |
| `1` | khác | `x` | Mặc định cộng | `00` | `00` |

*(Nhận xét: Tín hiệu `FlagW` được tách làm 2 bit độc lập `NZ` và `CV` giúp các lệnh logic như `ANDS`/`ORRS` chỉ cập nhật `N, Z` mà không làm sai lệch cờ `C, V` đã lưu trước đó.)*

#### 4.3.4. Logic điều kiện và `PCSrc` (`pc_logic.vhd`)
Thanh ghi `Flags(3:0)` lưu `(N, Z, C, V)`. Bộ kiểm tra điều kiện đánh giá `Cond = Instr(31:28)` theo Bảng 10 để tạo `CondEx`. Các tín hiệu ghi và nhảy đều được cổng hóa qua `CondEx`:
- `FlagWrite <= FlagW and (CondEx & CondEx)`
- `RegWrite <= RegW and CondEx`, `MemWrite <= MemW and CondEx`
- `PCSrc <= PCS and CondEx`, với `PCS = Branch or (RegW and (Rd = "1111"))` — cho phép cả lệnh nhảy `B` lẫn lệnh ghi vào `R15` (`ADD PC,...`, `LDR PC,...`) cập nhật `PC`.

**Bảng 10. Mã điều kiện và biểu thức cờ được hỗ trợ trong `pc_logic.vhd`.**

| `Cond` | Ký hiệu | Điều kiện | `Cond` | Ký hiệu | Điều kiện |
|---|---|---|---|---|---|
| `0000` | `EQ` | `Z = 1` | `1000` | `HI` | `C = 1` và `Z = 0` |
| `0001` | `NE` | `Z = 0` | `1001` | `LS` | `C = 0` hoặc `Z = 1` |
| `0010` | `CS/HS` | `C = 1` | `1010` | `GE` | `N = V` |
| `0011` | `CC/LO` | `C = 0` | `1011` | `LT` | `N /= V` |
| `0100` | `MI` | `N = 1` | `1100` | `GT` | `Z = 0` và `N = V` |
| `0101` | `PL` | `N = 0` | `1101` | `LE` | `Z = 1` hoặc `N /= V` |
| `0110` | `VS` | `V = 1` | `1110` | `AL` | Luôn thực thi (`1`) |
| `0111` | `VC` | `V = 0` | `1111` | — | Không thực thi (`0`) |

> `[Chèn Hình 4: Sơ đồ nguyên lý RTL của controller (Vivado)]`

### 4.4. Sơ đồ khối tổng thể (`top.vhd` & `top_zedboard.vhd`)
- **`top.vhd`:** Nối `arm` với `imem` và `dmem`, đưa `PC`, `Instr`, `ALUResult`, `WriteData`, `DataAdr`, `MemWrite` ra ngoài.
- **`top_zedboard.vhd`:**
  - **Đồng bộ Reset:** `RST_BTN` đi qua thanh ghi dịch 2 tầng `rst_sync` chạy theo `CLK_100M` để loại bỏ hiện tượng metastability khi nhấn/nhả nút cơ.
  - **Phân phối xung clock:** Dùng `BUFG` (`cpu_bufg`) đưa xung `CLK_100M` (100 MHz) tới `u_top` và mạch chốt kết quả (chỉ sử dụng 1 miền xung nhịp đồng bộ chuẩn, không dùng clock gating).
  - **Chốt trạng thái thành công:** Khi `MemWrite = '1'` và `DataAdr(7 downto 0) = X"58"` (`DMEM[88]`), bật `success_reg <= '1'` và lưu `success_data <= WriteData(7 downto 0)`.
  - **Bộ chọn hiển thị LED:** Mạch MUX thuần tổ hợp theo `SW(2 downto 0)` xuất 5 mẫu đèn phân biệt ra `LEDS(7 downto 0)` mà không làm tăng thanh ghi trạng thái.

> `[Chèn Hình 5: Sơ đồ nguyên lý RTL của top_zedboard (Vivado)]`

---

## 5. Mã hợp ngữ chương trình test

Chương trình kiểm thử (`test.s`, mã máy trong `memfile.dat` và `imem.vhd`) gồm **26 lệnh** từ địa chỉ `0x00` đến `0x64`, bao phủ các lệnh `SUB`, `ADD`, `SUBS`, `AND`, `ORR`, `LDR`, `STR`, `BNE`, `BEQ`, `B` và cơ chế đọc `R15` (`PC+8`):

1. **Khởi tạo & ghi mảng vào RAM (`0x00`–`0x24`):** `SUB R0, R15, R15` đặt `R0 = 0`; ghi mảng `A[0..3] = {3, 5, 7, 9}` vào `DMEM[64]`, `DMEM[68]`, `DMEM[72]`, `DMEM[76]`.
2. **Vòng lặp tính tổng mảng (`0x28`–`0x44`):** Dùng `LDR`, `ADD`, `SUBS R4, R4, #1`, `BNE LOOP` lặp 4 lần để tính tổng `R5 = 3 + 5 + 7 + 9 = 24 (0x18)`.
3. **Phép toán bit & nhảy có điều kiện (`0x48`–`0x58`):** `AND R7, R5, #15` (`= 8`), `ORR R7, R7, #4` (`= 12`), `SUBS R8, R5, #24` (`Z = 1`), `BEQ DONE` nhảy qua lệnh bẫy `ADD R7, R0, #0` tại `0x58`. Nếu bộ giải mã hoặc cờ Z hoạt động sai, lệnh bẫy sẽ xóa `R7 = 0`.
4. **Ghi kết quả & dừng (`0x5C`–`0x64`):** Ghi `DMEM[84] = 24` và `DMEM[88] = 12 (0x0C)`, rồi dừng tại `B END` (`0x64`).

**Bảng 11. Danh sách mã máy và ý nghĩa của chương trình kiểm thử (`test.s` / `imem.vhd`).**

| Địa chỉ | Mã máy | Lệnh | Ý nghĩa |
|---|---|---|---|
| `0x00` | `E04F000F` | `SUB R0, R15, R15` | `R0 = (PC+8) - (PC+8) = 0` |
| `0x04` | `E2801004` | `ADD R1, R0, #4` | `R1 = 4` (bước nhảy 1 từ = 4 byte) |
| `0x08` | `E2802003` | `ADD R2, R0, #3` | `A[0] = 3` |
| `0x0C` | `E5802040` | `STR R2, [R0, #64]` | `DMEM[64] <= 3` |
| `0x10` | `E2822002` | `ADD R2, R2, #2` | `A[1] = 5` |
| `0x14` | `E5802044` | `STR R2, [R0, #68]` | `DMEM[68] <= 5` |
| `0x18` | `E2822002` | `ADD R2, R2, #2` | `A[2] = 7` |
| `0x1C` | `E5802048` | `STR R2, [R0, #72]` | `DMEM[72] <= 7` |
| `0x20` | `E2822002` | `ADD R2, R2, #2` | `A[3] = 9` |
| `0x24` | `E580204C` | `STR R2, [R0, #76]` | `DMEM[76] <= 9` |
| `0x28` | `E2803040` | `ADD R3, R0, #64` | `R3 = 64` (con trỏ mảng) |
| `0x2C` | `E2804004` | `ADD R4, R0, #4` | `R4 = 4` (biến đếm vòng lặp) |
| `0x30` | `E2805000` | `ADD R5, R0, #0` | `R5 = 0` (biến tổng) |
| `0x34` | `E5936000` | `LOOP: LDR R6, [R3, #0]` | `R6 <= DMEM[ptr]` |
| `0x38` | `E0855006` | `ADD R5, R5, R6` | `sum += A[i]` |
| `0x3C` | `E0833001` | `ADD R3, R3, R1` | `ptr += 4` |
| `0x40` | `E2544001` | `SUBS R4, R4, #1` | `counter--`, cập nhật cờ `Z` |
| `0x44` | `1AFFFFFA` | `BNE LOOP` | Nếu `Z = 0`, quay lại `0x34` |
| `0x48` | `E205700F` | `AND R7, R5, #15` | `R7 = 24 & 15 = 8` |
| `0x4C` | `E3877004` | `ORR R7, R7, #4` | `R7 = 8 \| 4 = 12 (0x0C)` |
| `0x50` | `E2558018` | `SUBS R8, R5, #24` | `R8 = 24 - 24 = 0` (`Z = 1`) |
| `0x54` | `0A000000` | `BEQ DONE` | Nhảy tới `0x5C`, bỏ qua lệnh bẫy |
| `0x58` | `E2807000` | `ADD R7, R0, #0` | Lệnh bẫy (phải bị bỏ qua) |
| `0x5C` | `E5805054` | `DONE: STR R5, [R0, #84]` | `DMEM[84] <= 24 (0x18)` |
| `0x60` | `E5807058` | `STR R7, [R0, #88]` | `DMEM[88] <= 12 (0x0C)` |
| `0x64` | `EAFFFFFE` | `END: B END` | Lặp vô hạn tại chỗ |

---

## 6. Mô phỏng/thực thi và đánh giá

### 6.1. Công cụ và các testbench
Toàn bộ quá trình mô phỏng được thực hiện trên **Xilinx Vivado Simulator (`xsim` v2022.2)**. Dự án gồm 7 tệp testbench trong thư mục `testbench/` (Bảng 12).

**Bảng 12. Danh sách các testbench và phạm vi kiểm tra.**

| TT | Testbench | Phạm vi kiểm tra |
|---|---|---|
| 1 | `alu_tb.vhd` | Kiểm tra 4 phép toán `ADD`, `SUB`, `AND`, `ORR` và 4 cờ `N, Z, C, V` trên các giá trị biên/tràn số. |
| 2 | `regfile_tb.vhd` | Kiểm tra ghi/đọc `R0`–`R14`, đọc `R15` trả về `PC+8`, bỏ qua ghi vào `R15`. |
| 3 | `extend_tb.vhd` | Kiểm tra 3 chế độ mở rộng hằng số `ImmSrc = "00", "01", "10"` (bao gồm số âm cho Branch). |
| 4 | `controller_tb.vhd` | Kiểm tra giải mã lệnh và cập nhật/kiểm tra cờ của `main_decoder`, `alu_decoder`, `pc_logic`. |
| 5 | `datapath_tb.vhd` | Kiểm tra phối hợp `pc`, `regfile`, `extend`, `alu` và các bộ `mux` trong `datapath`. |
| 6 | `top_tb.vhd` | Testbench hệ thống tích hợp **mô hình tham chiếu (reference model)** kiểm tra từng chu kỳ tất cả thanh ghi `R0`–`R14`, cờ `N/Z/C/V`, bus điều khiển và toàn bộ các lần ghi `dmem`. |
| 7 | `arm_tb.vhd` | Testbench mức bo mạch (`top_zedboard`): kiểm tra đủ 8 tổ hợp `SW[2:0]`, tính độc lập của `SW[7:3]`, trạng thái trong khi giữ Reset và chạy lại sau Reset (dùng cho cả Behavioral và Post-Impl Timing Simulation). |

### 6.2. Dạng sóng mô phỏng chức năng (`top_tb.vhd`)
Quan sát dạng sóng mô phỏng `top_tb.vhd` (Hình 7) và nhật ký `BTL_TKS.sim/sim_1/behav/xsim/simulate.log`, hoạt động từng giai đoạn khớp hoàn toàn với kịch bản lý thuyết:
- **Giai đoạn Reset (`0`–`20 ns`):** Khi `reset = '1'`, `PC = 0x00000000`, `Instr = E04F000F` (lệnh đầu tiên được đọc tổ hợp từ `imem`), các thanh ghi `R0..R8` giữ ở `0x00000000` và `MemWrite = '0'`.
- **Khởi tạo & ghi mảng (`20`–`115 ns`):** Sau khi `reset` hạ về `'0'` (tại `22 ns`), tại mỗi cạnh lên `clk` (`25 ns`, `35 ns`, `45 ns`,...), `PC` tăng tuần tự 4 byte (`0x00 -> 0x04 -> 0x08 -> ...`). `R1` được chốt `0x04` tại `35 ns`; `R2` nhận `0x03` tại `45 ns`; sau đó `STR R2, [R0, #64]` bật `MemWrite = '1'` với `DataAdr = 0x40 (64)` và `WriteData = 0x03` tại `55 ns` (`seen` tăng `00 -> 01`). Tương tự, các phần tử `5, 7, 9` được ghi lần lượt vào địa chỉ `68, 72, 76` tại `75 ns, 95 ns, 115 ns` (`seen` tăng `01 -> 03 -> 07 -> 0F`).
- **Vòng lặp, logic & kết thúc (`115`–`522 ns`):** Vòng lặp `LOOP` chạy đủ 4 lượt (`R4` giảm `4 -> 3 -> 2 -> 1 -> 0`); tại lượt cuối cờ `Z` bật lên `1` khiến `BNE` không nhảy và chuyển sang tính `AND`/`ORR` (`R7 = 12`). `BEQ DONE` nhảy qua lệnh bẫy `0x58` để ghi `DMEM[84] = 24` (`395 ns`) và `DMEM[88] = 12` (`405 ns`).
- **Kết luận mô phỏng chức năng:** Biến đếm lỗi `err_cnt = 0` trong suốt toàn bộ quá trình chạy; log xác nhận **`TOP_TB PASSED: 6/6 writes correct (Array Sum = 24, Final Result = 12), 50 cycles matched the reference model`**.

> `[Chèn Hình 7: Dạng sóng Behavioral Simulation của top_tb]`

### 6.3. Mô phỏng định thời sau thực thi (`arm_tb.vhd` — Post-Implementation Timing Simulation)
Netlist sau Place & Route cùng thông số trễ cổng và dây dẫn vật lý (SDF) được mô phỏng bằng `arm_tb.vhd` ở xung nhịp **100 MHz** (`CLK_PERIOD = 10 ns`, Hình 13):
- **Giai đoạn khởi tạo (`0`–`~100 ns`):** Khi `RST_BTN = '1'` và `SW = 0x00`, ngõ ra `LEDS[7:0]` có khoảng `XX` rất ngắn ngay tại `0 ns` trước khi cấu hình vật lý ổn định, sau đó giữ chắc ở `0x00`.
- **Giai đoạn thực thi & chuyển chế độ công tắc:** Sau khi nhả `RST_BTN`, CPU hoàn tất 39 lệnh sau 2 chu kỳ đồng bộ `rst_sync` + 39 chu kỳ clock (~410 ns). Khi `SW` đổi lần lượt qua các chế độ `SW[2:0]`, trên dạng sóng `LEDS[7:0]` xuất hiện **xung nhọn chuyển tiếp (glitch)** kéo dài vài ns (hiển thị `XX` ngắn) trước khi ổn định ở giá trị đúng (`0x8C`, `0x64`, `0xFE`, `0xEA`, `0x0C`). Nguyên nhân là độ lệch trễ đi dây vật lý giữa 8 đường tổ hợp `LD7..LD0` từ bộ MUX ra các chân IOB; các glitch này không ảnh hưởng đến mạch vì `LEDS` không đi vào thanh ghi lấy mẫu nào, và mắt người không thể nhìn thấy ở thang ns.
- **Giai đoạn kiểm tra Reset lại (`~650`–`1365 ns`):** Khi nhấn `RST_BTN = '1'` trong 25 ns, sau 2 cạnh lên clock qua `rst_sync`, mạch xóa `LEDS` về `0x00` (hoặc `0x0F` / `0xE0` khi `SW = 010` / `011`); khi nhả `RST_BTN`, CPU chạy lại hoàn chỉnh và kết thúc với `sim_done = TRUE`.
- **Kết quả (`BTL_TKS.sim/sim_1/impl/timing/xsim/simulate.log`):** Đạt **`ARM_TB PASSED: all 8 LED display modes and reset behave correctly`** tại `1365 ns`, không có bất kỳ vi phạm `setup/hold` nào.

> `[Chèn Hình 13: Dạng sóng Post-Implementation Timing Simulation của arm_tb]`

---

## 7. Triển khai trên FPGA

### 7.1. Công cụ và bo mạch
- **Công cụ:** Xilinx Vivado v2022.2 (Synthesis, Implementation, Static Timing Analysis, Power, DRC, Bitstream).
- **Chip & Bo mạch:** Zynq-7000 `xc7z020clg484-1` trên bo mạch **ZedBoard**.
- **Ràng buộc:** Tệp `constraint/zedboard.xdc` gán xung nhịp 100 MHz (`Y9`), nút `BTNC` (`P16`), 8 công tắc `SW[7:0]` và 8 đèn `LEDS[7:0]` (Bảng 5).

### 7.2. Tài nguyên sử dụng
Trích xuất từ báo cáo sau đặt và đi dây (`BTL_TKS.runs/impl_1/top_zedboard_utilization_placed.rpt` và bảng Utilization Hierarchy ở Hình 8):

**Bảng 13. Tài nguyên phần cứng trên `xc7z020clg484-1` (sau Place & Route).**

| Loại tài nguyên (Site Type) | Đã dùng (Used) | Tổng số (Available) | Tỷ lệ (Util%) |
|---|---|---|---|
| **Slice LUTs** | **318** | 53.200 | **0,60%** |
| — *LUT as Logic* | 242 | 53.200 | 0,45% |
| — *LUT as Memory (Distributed RAM)* | 76 | 17.400 | 0,44% |
| **Slice Registers (Flip-Flops)** | **52** | 106.400 | **0,05%** |
| **Register as Latch** | **0** | 106.400 | **0,00%** |
| **Slice** | **120** | 13.300 | **0,90%** |
| **Block RAM Tile (BRAM)** | **0** | 140 | **0,00%** |
| **DSPs** | **0** | 220 | **0,00%** |
| **Bonded IOBs** | **13** | 200 | **6,50%** |
| **BUFGCTRL** | **2** | 32 | **6,25%** |

**Phân tích chuyên sâu theo phân cấp (`Hình 8`):**
- **Phân bổ tài nguyên:** Toàn hệ thống chỉ tiêu tốn **318/53.200 LUTs (0,60%)**, **52/106.400 FFs (0,05%)** và **120/13.300 Slices (0,90%)** — dư hơn 99% tài nguyên cho các mở rộng sau này. Trong đó, lõi `u_top` chiếm **312 LUTs** (236 Logic, 76 LUTRAM) và **33 Flip-Flops**; lớp bọc `top_zedboard` chỉ tốn thêm **6 LUTs** và **19 Flip-Flops** (`rst_sync`, `success_reg`, `success_data`).
- **Lý do dùng LUTRAM thay vì BRAM và chỉ có 33 FF trong `u_top`:** Do kiến trúc đơn chu kỳ yêu cầu đọc `regfile` và `dmem` **bất đồng bộ (tổ hợp)** trong cùng chu kỳ, trong khi Block RAM của dòng Zynq 7-series chỉ hỗ trợ đọc đồng bộ, nên Vivado tự động ánh xạ cả `regfile` (15×32-bit) lẫn `dmem` (64×32-bit) vào **Distributed RAM (`76 LUT as Memory`)**. Vì `regfile` đã nằm trong LUTRAM, **33 Flip-Flops** còn lại của `u_top` chính là thanh ghi `PC` (các bit cao không dùng đến bị tối ưu hằng số khi tổng hợp) và thanh ghi cờ `Flags(3:0)`.
- **Bộ nhớ lệnh `imem`:** Vì chứa hằng số ROM cố định lúc tổng hợp, Vivado chuyển `imem` thành **LUT as Logic** và tối ưu gộp xuyên ranh giới với bộ giải mã. Số IOB sử dụng là **13** (gồm `CLK_100M`, `RST_BTN`, `SW[2:0]` và `LEDS[7:0]`; 5 chân `SW[7:3]` chưa nối logic bên trong nên bị tối ưu). Thiết kế hoàn toàn không phát sinh **Latch** (`0`).

> `[Chèn Hình 8: Bảng Utilization Hierarchy trong Vivado]`

### 7.3. Phân tích thời gian
Ràng buộc xung nhịp hệ thống `clk_100m_pin` là **10,000 ns (100 MHz)**. Kết quả từ `top_zedboard_timing_summary_routed.rpt` (Hình 9, 10, 11) được tóm tắt ở Bảng 14.

**Bảng 14. Kết quả phân tích thời gian tĩnh sau đi dây ở 100 MHz.**

| Đại lượng | Giá trị | Trạng thái |
|---|---|---|
| Độ dư setup xấu nhất (**WNS**) | **+0,432 ns** | Đạt (`0/882` điểm vi phạm) |
| Tổng độ dư âm setup (**TNS**) | **0,000 ns** | Đạt |
| Độ dư hold xấu nhất (**WHS**) | **+0,127 ns** (nội miền `clk_100m_pin`: `+0,262 ns`) | Đạt (`0/882` điểm vi phạm) |
| Tổng độ dư âm hold (**THS**) | **0,000 ns** | Đạt |
| Độ dư độ rộng xung (**WPWS**) | **+3,750 ns** | Đạt (`0/174` điểm vi phạm) |
| Chu kỳ nhỏ nhất ($T_{\min} = 10,000 - \text{WNS}$) | **9,568 ns** | — |
| Tần số hoạt động tối đa ($f_{\max} = 1 / T_{\min}$) | **$\approx$ 104,52 MHz** | Vượt mức 100 MHz |

**Phân tích chi tiết đường găng (Path 1–7 trong `Hình 11`):**
- **Đường găng dài nhất (Path 1 — Slack `+0,432 ns`, Total Delay `9,584 ns`, 12 Levels):** Đi từ thanh ghi `PC` (`u_top/arm_inst/dp/pcreg/q_reg[4]/C`) $\rightarrow$ giải mã lệnh `imem` $\rightarrow$ đọc `regfile` (`RAMD32`) $\rightarrow$ chuỗi cộng `alu` (4 khối `CARRY4`) $\rightarrow$ mạch so sánh `= 0` (`LUT6`) $\rightarrow$ chốt vào thanh ghi cờ Z (`u_top/arm_inst/c/pl/Flags_reg[2]/D`). Đường cập nhật cờ Z là đường chậm nhất vì cờ Z phụ thuộc vào toàn bộ 32 bit kết quả của bộ cộng `CARRY4` nối tiếp mạch kiểm tra bằng `0`.
- **Các đường tiếp theo (Path 2–7 — Slack `+0,483` đến `+0,595 ns`, Delay `9,056`–`9,181 ns`, 8–9 Levels):** Đều xuất phát từ `pcreg` (`q_reg[4]` hoặc `q_reg[2]`) qua `regfile` và `alu` tới cổng ghi dữ liệu của các ô `RAM` thuộc `dmem`.
- **Phân tích nguyên nhân trễ:** Trong cả 7 đường găng, **Net Delay chiếm tới 63%–70%** (`5,786–6,725 ns`) trong khi **Logic Delay chỉ chiếm 30%–37%** (`2,556–3,394 ns`). Nguyên nhân chính là **High Fanout = 63–65** tại đầu ra của `PC` (vì `PC` phải lái đồng thời toàn bộ logic giải mã ROM lệnh và các bộ cộng). Do đó, để nâng tần số lên cao hơn nữa, biện pháp hiệu quả nhất là giảm fanout hoặc chia đường ống (Pipeline).
- **Tín hiệu chưa ràng buộc I/O:** `check_timing` báo 1 ngõ vào (`RST_BTN` đã có `set_false_path` và bộ đồng bộ 2 FF) và 8 ngõ ra (`LEDS[7:0]` chỉ nối ra LED quan sát) không có `input_delay`/`output_delay`, hoàn toàn không ảnh hưởng đến độ tin cậy của 832 đường thanh ghi nội bộ.

> `[Chèn Hình 9: Design Timing Summary, Hình 10: Intra-Clock Paths, Hình 11: Chi tiết Setup Path 1–7]`

### 7.4. Công suất và Kiểm tra quy tắc thiết kế (Power & DRC)
- **Công suất (`top_zedboard_power_routed.rpt`):** Tổng công suất ước lượng trên chip là **0,126 W** (Công suất động: **0,020 W**, Công suất tĩnh: **0,106 W**), nhiệt độ tiếp giáp ước tính **26,5 °C**, nằm rất xa ngưỡng nhiệt độ tối đa (`83,5 °C` môi trường).
- **Kiểm tra DRC (`top_zedboard_drc_routed.rpt` & Hình 12):** **0 Errors, 0 Critical Warnings**, chỉ có 1 cảnh báo `ZPS7-1` (*"The PS7 cell must be used in this Zynq design..."*) — đây là cảnh báo tiêu chuẩn và chấp nhận được khi triển khai mạch thuần logic trên phần PL của Zynq-7000 mà không sử dụng nhân xử lý cứng PS7.

> `[Chèn Hình 12: Report DRC]`

### 7.5. Kiểm thử phần cứng trên ZedBoard
**Quy trình nạp và chạy trên bo mạch:**
1. Kiểm tra jumper `J18` ở mức `1V8` (mặc định), kết nối cáp Micro-USB vào cổng **PROG (J17)** trên ZedBoard và bật nguồn.
2. Trong **Vivado Hardware Manager**: `Open Target -> Auto Connect`, chọn `Program Device` để nạp file bitstream `top_zedboard.bit` (đèn `DONE` màu xanh dương sáng).
3. Thao tác nút nhấn `BTNC` (`RST_BTN`) và công tắc `SW2..SW0` (`SW[2:0]`) theo Bảng 15 để kiểm chứng trên 8 đèn `LD7..LD0`.

**Bảng 15. Kịch bản 6 bước kiểm tra thực tế trên bo mạch ZedBoard.**

| Bước | Thao tác trên ZedBoard | Ý nghĩa kiểm tra | Giá trị Hex | Các đèn LED sáng (`LD7..LD0`) |
|---|---|---|---|---|
| **1** | **Nhấn giữ `BTNC`**, gạt `SW[2:0] = 010` | Kiểm tra Reset & byte thấp lệnh đầu `E04F000F` | `0x0F` | **LD3, LD2, LD1, LD0** |
| **2** | **Nhả `BTNC`**, gạt `SW[2:0] = 000` | Cờ thành công (`LD7=1`) + kết quả `DMEM[88] = 12` | `0x8C` | **LD7, LD3, LD2** |
| **3** | Gạt `SW[2:0] = 001` | Địa chỉ `PC` dừng tại vòng lặp `B END` | `0x64` | **LD6, LD5, LD2** |
| **4** | Gạt `SW[2:0] = 010` | Byte thấp của lệnh cuối `EAFFFFFE` | `0xFE` | **LD7, LD6, LD5, LD4, LD3, LD2, LD1** *(LD0 tắt)* |
| **5** | Gạt `SW[2:0] = 011` | Byte cao của lệnh cuối `EAFFFFFE` | `0xEA` | **LD7, LD6, LD5, LD3, LD1** |
| **6** | Gạt `SW[2:0] = 100` | Giá trị `12` thuần túy tại `DMEM[88]` | `0x0C` | **LD3, LD2** |

*(Ghi chú: Các tổ hợp `101`, `110`, `111` mặc định hiển thị giống `000` (`0x8C`); các công tắc `SW[7:3]` không làm thay đổi LED.)*

> `[Chèn ảnh chụp thực tế bo mạch ZedBoard đang chạy và sáng đèn LED theo Bảng 15]`

---

## 8. Đánh giá kết quả

### 8.1. So sánh với yêu cầu ban đầu

**Bảng 16. Đối chiếu yêu cầu đề bài và kết quả đạt được.**

| Yêu cầu | Kết quả đạt được | Trạng thái |
|---|---|---|
| Hỗ trợ tối thiểu 7 lệnh: `ADD`, `SUB`, `AND`, `ORR`, `LDR`, `STR`, `B` | Cài đặt đầy đủ, hỗ trợ thêm bit `S` (`SUBS`,...) và 14 mã điều kiện (`BEQ`, `BNE`,...) | **Đạt** |
| Mô hình hóa RTL bằng VHDL rõ ràng, phân cấp | 15 tệp VHDL tách bạch `controller`, `datapath`, `arm`, `top`, `top_zedboard` | **Đạt** |
| Chương trình hợp ngữ kiểm thử bao phủ cao | Chương trình `test.s` (26 lệnh): mảng, vòng lặp, logic bit, nhảy có/không điều kiện | **Đạt** |
| Mô phỏng chức năng trên Vivado Simulator | 5 unit TB + `top_tb` (50/50 chu kỳ khớp mô hình tham chiếu) + `arm_tb` đều PASS | **Đạt** |
| Tổng hợp, thực thi, ràng buộc chân FPGA | Hoàn tất trên `xc7z020clg484-1`, `zedboard.xdc` đúng chuẩn `LVCMOS33`/`LVCMOS18` | **Đạt** |
| Báo cáo tài nguyên & thời gian ($T_{\min}$, $f_{\max}$) | `318` LUTs (`0,60%`), `52` FFs (`0,05%`), `WNS = +0,432 ns`, $f_{\max} \approx 104,52\text{ MHz}$ | **Đạt** |
| Mô phỏng định thời sau thực thi | `arm_tb` Post-Implementation Timing Simulation đạt PASS ở 100 MHz | **Đạt** |
| Tạo bitstream & kiểm thử trên ZedBoard | Bitstream 0 lỗi DRC, kiểm chứng theo 6 bước trên Bảng 15 | **Đạt** *(chèn ảnh thực tế)* |

### 8.2. Ưu điểm
- **Rất gọn nhẹ:** Chỉ chiếm **0,60% LUTs** và **0,05% Flip-Flops** của chip Zynq XC7Z020, `0` Latch, `0` BRAM, `0` DSP.
- **Một miền xung nhịp đồng bộ chuẩn:** Sử dụng `BUFG` trực tiếp ở 100 MHz với biên độ dự trữ thời gian dương (`WNS = +0,432 ns`), không dùng clock gating phức tạp.
- **Kiểm chứng nhiều tầng:** Kiểm tra từ mức khối con, mức hệ thống đối chiếu mô hình tham chiếu (`top_tb`), đến mức bo mạch sau đi dây có độ trễ vật lý (`arm_tb` timing sim).
- **Giao diện LED trực quan:** Chỉ cần 2 thanh ghi chốt kết quả nhưng cho phép kiểm tra độc lập 5 đại lượng khác nhau (cờ thành công, `DMEM[88]`, `PC`, byte thấp/cao của `Instr`) với mẫu đèn không trùng lặp.

### 8.3. Hạn chế
- **Tập lệnh còn tối thiểu:** Chưa hỗ trợ các lệnh mở rộng như `MOV`, `CMP`, `BL`, bộ dịch bit (barrel shifter), độ lệch âm hoặc truy cập byte/nửa từ (`LDRB`/`STRB`).
- **Bộ nhớ kích thước nhỏ:** `imem` và `dmem` giới hạn ở 64 từ (256 byte) mỗi bộ nhớ, đánh địa chỉ theo từ (`a(7 downto 2)`).
- **Giới hạn tần số của kiến trúc đơn chu kỳ:** Toàn bộ 5 công đoạn thực thi phải hoàn thành trong một chu kỳ clock nên đường găng dài (`9,584 ns`, chủ yếu do Net Delay từ fanout cao của `PC`), giới hạn tần số tối đa ở mức $\sim 104,52\text{ MHz}$.

### 8.4. Hiệu năng
Với $CPI = 1$ tại tần số **100 MHz**, bộ vi xử lý đạt thông lượng **100 MIPS** (100 triệu lệnh/giây). Chương trình kiểm thử `test.s` thực thi tổng cộng **39 chu kỳ** từ lúc nhả reset đến khi vào vòng lặp `B END` (tương ứng **0,39 µs** ở 100 MHz). Vì tốc độ thực thi rất nhanh so với phản xạ thị giác, mạch chốt `success_reg` và bộ chọn `SW[2:0]` giúp quan sát ổn định các trạng thái kết quả cuối ngay sau khi nhả nút `BTNC`.

---

## 9. Kết luận

Đồ án đã thiết kế, mô phỏng và triển khai thành công bộ vi xử lý **ARM 32-bit đơn chu kỳ** bằng ngôn ngữ VHDL trên công cụ Vivado v2022.2 và bo mạch ZedBoard (`xc7z020clg484-1`). Hệ thống vượt qua đầy đủ các bài kiểm tra mô phỏng chức năng (`top_tb` khớp 50/50 chu kỳ) và mô phỏng định thời sau thực thi ở 100 MHz (`arm_tb` PASS), đạt `WNS = +0,432 ns` ($f_{\max} \approx 104,52\text{ MHz}$) với mức tiêu thụ tài nguyên rất thấp (`318` LUTs, `52` FFs).

**Hướng phát triển tiếp theo:** Nâng cấp kiến trúc lên **ARM Pipeline 5 tầng** kèm khối phát hiện và xử lý xung đột dữ liệu/điều khiển (Hazard Unit) để rút ngắn đường găng và tăng tần số xung nhịp; mở rộng thêm các lệnh `MOV`, `CMP`, `BL`, bộ dịch bit và tích hợp ngoại vi giao tiếp chuẩn UART/AXI để quan sát trực tiếp toàn bộ bộ nhớ trên máy tính.

---

## Phụ lục A: Tài liệu tham khảo

1. S. L. Harris & D. M. Harris, *Digital Design and Computer Architecture: ARM Edition*, Morgan Kaufmann, 2015.
2. Arm Ltd., *ARM Architecture Reference Manual (ARMv7-A/R / ARMv4 ISA)*.
3. AMD Xilinx, *Vivado Design Suite User Guide: Synthesis (UG901), Implementation (UG904), Design Analysis and Closure Techniques (UG906)*.
4. Avnet / Digilent, *ZedBoard Hardware User's Guide* & tệp ràng buộc chân *Zedboard-Master.xdc*.
5. Bài giảng môn học Thiết kế hệ thống số (*Lecture 9: Microarchitecture*).

---

## Phụ lục B: Mã nguồn và tệp nộp kèm

Toàn bộ dự án được đóng gói kèm báo cáo gồm:
- `rtl/`: 15 tệp thiết kế phần cứng VHDL (`arm.vhd`, `datapath.vhd`, `controller.vhd`, `top.vhd`, `top_zedboard.vhd`,...).
- `testbench/`: 7 tệp testbench kiểm chứng từ mức đơn vị đến mức bo mạch (`top_tb.vhd`, `arm_tb.vhd`,...).
- `constraint/`: Tệp ràng buộc chân `zedboard.xdc`.
- `test.s`, `memfile.dat`: Chương trình hợp ngữ kiểm thử và mã máy hex.
- `BTL_TKS.xpr`: Tệp dự án Vivado v2022.2 (kèm các báo cáo tổng hợp và kết quả mô phỏng).
