# Tài liệu giải thích dự án: Bộ vi xử lý ARM Single-Cycle trên ZedBoard (`BTL_TKS`)

Tài liệu này tổng hợp toàn bộ kiến trúc phần cứng, nguyên lý hoạt động, chương trình kiểm thử, kết quả mô phỏng và hướng dẫn kiểm tra thực tế trên board **ZedBoard (Zynq-7000 `XC7Z020-CLG484-1`)** của dự án.

---

## 1. Tổng quan dự án

Dự án thiết kế và triển khai một **bộ vi xử lý ARMv4 Single-Cycle 32-bit** bằng ngôn ngữ **VHDL** trên phần mềm **Xilinx Vivado (v2022.2)**, hướng tới chạy thực tế trên kit **ZedBoard** với xung nhịp hệ thống **100 MHz**.

Mỗi lệnh ARM (trừ lệnh đầu tiên ngay khi nhả reset) được thực thi trọn vẹn trong **1 chu kỳ xung nhịp**:
- Lấy lệnh từ bộ nhớ lệnh (`imem`) theo địa chỉ `PC`.
- Giải mã lệnh (`controller`) và đọc thanh ghi (`regfile`).
- Tính toán hoặc tính địa chỉ bộ nhớ bằng `alu`.
- Đọc/ghi bộ nhớ dữ liệu (`dmem`) nếu là `LDR`/`STR`.
- Cập nhật thanh ghi đích, cờ trạng thái (`N, Z, C, V`) và `PC` tiếp theo tại cạnh lên của xung clock.

---

## 2. Cấu trúc thư mục và các file trong dự án

### 2.1. Khối RTL (`rtl/`)
| File | Chức năng |
|---|---|
| `rtl/pc.vhd` | Thanh ghi `PC` 32-bit, reset bất đồng bộ về `0x00000000`, cập nhật `d` tại cạnh lên `clk`. |
| `rtl/mux.vhd` | Bộ chọn kênh `2-to-1` tham số hóa độ rộng bit (`WIDTH`). |
| `rtl/extend.vhd` | Khối mở rộng hằng số (`ExtImm`) theo `ImmSrc`: `00` (8-bit unsigned cho Data Processing), `01` (12-bit unsigned cho `LDR`/`STR`), `10` (24-bit có dấu dịch trái 2 bit cho lệnh nhảy `B`). |
| `rtl/regfile.vhd` | Tập 15 thanh ghi đa dụng 32-bit (`R0`–`R14`), đọc bất đồng bộ 2 cổng (`ra1`, `ra2`), ghi đồng bộ (`we3`). Khi đọc `R15` (`"1111"`), trả về `PC + 8` (`PCPlus8`) đúng chuẩn ARM. |
| `rtl/alu.vhd` | Khối tính toán số học/logic 32-bit hỗ trợ 4 phép toán theo `ALUControl`: `00` (`ADD`), `01` (`SUB`), `10` (`AND`), `11` (`ORR`), đồng thời xuất 4 cờ `ALUFlags = (N, Z, C, V)`. |
| `rtl/main_decoder.vhd` | Giải mã nhóm lệnh chính theo `Op = Instr(27:26)` và `Funct = Instr(25:20)` (Data Processing Register/Immediate, `STR`, `LDR`, `Branch`) để sinh các tín hiệu điều khiển `RegSrc`, `ImmSrc`, `ALUSrc`, `MemtoReg`, `RegW`, `MemW`, `Branch`, `ALUOp`. |
| `rtl/alu_decoder.vhd` | Giải mã phép toán ALU (`ALUControl`) và tín hiệu cho phép ghi cờ (`FlagW`) dựa trên `ALUOp` và `Funct(4:0)` (`ADD`, `SUB`, `AND`, `ORR`, bit `S = Funct(0)`). |
| `rtl/pc_logic.vhd` | Lưu trữ thanh ghi cờ `Flags (N, Z, C, V)`, kiểm tra đủ 14 mã điều kiện ARM (`EQ`, `NE`, `CS`, `CC`, `MI`, `PL`, `VS`, `VC`, `HI`, `LS`, `GE`, `LT`, `GT`, `LE`, `AL`) dựa trên `Cond = Instr(31:28)` để tạo `CondEx`, từ đó cho phép/chặn `PCSrc`, `RegWrite`, `MemWrite`, `FlagWrite`. |
| `rtl/controller.vhd` | Ghép nối `main_decoder`, `alu_decoder` và `pc_logic`. |
| `rtl/datapath.vhd` | Đường dữ liệu hoàn chỉnh gồm `pc`, `PCPlus4`, `PCPlus8`, `regfile`, `extend`, `alu` và các bộ `mux`. |
| `rtl/arm.vhd` | Lõi xử lý ARM hoàn chỉnh kết nối `controller` và `datapath`. |
| `rtl/imem.vhd` | Bộ nhớ lệnh ROM 64 từ 32-bit (`0..63`), đọc bất đồng bộ theo `a(7 downto 2)`, chứa sẵn chương trình kiểm thử hợp ngữ. |
| `rtl/dmem.vhd` | Bộ nhớ dữ liệu RAM 64 từ 32-bit (`0..63`), đọc bất đồng bộ, ghi đồng bộ tại cạnh lên `clk` theo `a(7 downto 2)`. |
| `rtl/top.vhd` | Kết nối `arm`, `imem` và `dmem`, đưa các bus giám sát (`PC`, `Instr`, `ALUResult`, `WriteData`, `DataAdr`, `MemWrite`) ra ngoài. |
| `rtl/top_zedboard.vhd` | Module Top-level cho ZedBoard: đồng bộ nút reset, đệm xung clock `BUFG`, chốt kết quả ghi `DMEM[88]` và chọn tín hiệu hiển thị ra 8 LED qua `SW(2 downto 0)`. |

### 2.2. Ràng buộc chân FPGA (`constraint/`)
- `constraint/zedboard.xdc`: Khai báo chuẩn điện áp và ánh xạ chân cho `XC7Z020-CLG484-1`:
  - `CLK_100M`: Chân `Y9` (`LVCMOS33`), ràng buộc chu kỳ clock `10.000 ns` (100 MHz).
  - `RST_BTN`: Nút giữa `BTNC` — chân `P16` (`LVCMOS18`), đặt `set_false_path`.
  - `SW[7:0]`: 8 công tắc `F22, G22, H22, F21, H19, H18, H17, M15` (`LVCMOS18`).
  - `LEDS[7:0]`: 8 đèn LED `T22, T21, U22, U21, V22, W22, U19, U14` (`LVCMOS33`).

### 2.3. Kiểm thử và chương trình mẫu (`testbench/`, `test.s`, `memfile.dat`)
- `test.s` & `memfile.dat`: Mã nguồn hợp ngữ ARM và mã máy hex tương ứng (26 lệnh) nạp vào `imem.vhd`.
- `testbench/alu_tb.vhd`, `regfile_tb.vhd`, `extend_tb.vhd`, `controller_tb.vhd`, `datapath_tb.vhd`: Các unit testbench kiểm tra từng khối thành phần.
- `testbench/top_tb.vhd`: Testbench hệ thống (`top`) tích hợp mô hình tham chiếu (reference model) kiểm tra từng chu kỳ thanh ghi `R0..R14`, cờ `N/Z/C/V`, bus và mọi lần ghi `dmem`.
- `testbench/arm_tb.vhd`: Testbench mức board (`top_zedboard`) kiểm tra đầy đủ các chế độ hiển thị `SW[2:0]`, tính độc lập của `SW[7:3]`, trạng thái trong khi giữ Reset và chạy lại chương trình sau Reset.

---

## 3. Nguyên lý hoạt động chi tiết

### 3.1. Kiến trúc lõi ARM (`arm.vhd`)
```
                  +-----------------------------------+
                  |            controller             |
  Instr[31:12] -->| main_decoder | alu_decoder | pc_logic |<-- ALUFlags (N,Z,C,V)
                  +-----------------------------------+
                     |   |   |   |   |   |   |   |
                     v   v   v   v   v   v   v   v
                  +-----------------------------------+
  Instr[31:0] --->|             datapath              |<-- ReadData (từ dmem)
                  | pc -> PCPlus4/8 -> regfile -> alu |
                  +-----------------------------------+
                    |              |            |
                    v              v            v
                   PC          ALUResult    WriteData
```

1. **Đường lệnh & `PC`**: `PC` trỏ vào `imem` để lấy `Instr`. Bộ cộng tính `PCPlus4 = PC + 4` và `PCPlus8 = PC + 8`. Nếu `PCSrc = 1` (lệnh nhảy thỏa điều kiện hoặc ghi vào `R15`), `PCNext` nhận giá trị `Result` từ ALU/DMEM; ngược lại nhận `PCPlus4`.
2. **Đọc thanh ghi & hằng số**:
   - `ra1mux` chọn `Instr(19:16)` (`Rn`) hoặc `R15` (`0xF`) khi thực hiện lệnh nhảy `B` (`RegSrc(0) = '1'`) để tính địa chỉ đích `PC + 8 + ExtImm`.
   - `ra2mux` chọn `Instr(3:0)` (`Rm`) hoặc `Instr(15:12)` (`Rd`) khi thực hiện `STR` (`RegSrc(1) = '1'`).
   - `ext` mở rộng hằng số theo từng loại lệnh.
3. **Thực thi & ghi nhớ**:
   - `alu` tính kết quả từ `SrcA` và `SrcB` (chọn giữa `WriteData` và `ExtImm` qua `ALUSrc`).
   - Với lệnh `LDR`/`STR`, `ALUResult` chính là địa chỉ `DataAdr` đưa vào `dmem`.
   - `pc_logic` kiểm tra điều kiện `Cond` trên `Flags` đã chốt từ lệnh có bit `S=1` trước đó để quyết định cho phép ghi thanh ghi (`RegWrite`), ghi RAM (`MemWrite`), cập nhật cờ (`FlagWrite`) hay nhảy (`PCSrc`).

### 3.2. Chương trình kiểm thử (`test.s` / `imem.vhd`)
Chương trình gồm **26 lệnh** (từ địa chỉ `0x00` đến `0x64`), kiểm tra toàn diện các nhóm lệnh `SUB`, `ADD`, `SUBS`, `AND`, `ORR`, `LDR`, `STR`, `BNE`, `BEQ`, `B`:

1. **Khởi tạo & ghi mảng vào RAM (`0x00` – `0x24`)**:
   - Dùng `SUB R0, R15, R15` để đặt `R0 = (PC+8) - (PC+8) = 0`, đặt bước nhảy `R1 = 4`.
   - Ghi mảng 4 phần tử `A = {3, 5, 7, 9}` lần lượt vào `DMEM[64]`, `DMEM[68]`, `DMEM[72]`, `DMEM[76]`.
2. **Vòng lặp tính tổng mảng (`0x28` – `0x44`)**:
   - Con trỏ `R3 = 64`, biến đếm `R4 = 4`, tổng `R5 = 0`.
   - Lặp 4 lần (`LDR` → `ADD` → tăng con trỏ → `SUBS R4, R4, #1` → `BNE LOOP`).
   - Kết thúc vòng lặp: `R5 = 3 + 5 + 7 + 9 = 24 (0x18)`.
3. **Kiểm tra logic & nhảy có điều kiện (`0x48` – `0x58`)**:
   - `AND R7, R5, #15` → `R7 = 24 & 15 = 8`.
   - `ORR R7, R7, #4` → `R7 = 8 | 4 = 12 (0x0C)`.
   - `SUBS R8, R5, #24` → `R8 = 0`, bật cờ `Z = 1`.
   - `BEQ DONE` → nhảy qua lệnh bẫy `ADD R7, R0, #0` tại `0x58` xuống `0x5C`.
4. **Ghi kết quả & dừng (`0x5C` – `0x64`)**:
   - `STR R5, [R0, #84]` → ghi `DMEM[84] = 24`.
   - `STR R7, [R0, #88]` → ghi `DMEM[88] = 12` (đánh dấu hoàn thành).
   - `B END` tại `0x64` (`EAFFFFFE`) → lặp vô hạn tại chỗ.

### 3.3. Khối giao tiếp ZedBoard (`top_zedboard.vhd`)
- **Đồng bộ Reset**: `RST_BTN` đi qua thanh ghi dịch 2 tầng `rst_sync` chạy theo `CLK_100M` để tạo `reset_cpu` tránh lỗi metastability khi nhấn/nhả nút cơ.
- **Clock hệ thống**: `CLK_100M` đi qua `BUFG` (`cpu_bufg`) cấp trực tiếp cho `u_top` và mạch chốt kết quả ở tần số **100 MHz** (thiết kế đơn giản, 1 miền xung clock chuẩn).
- **Chốt trạng thái thành công**: Khi `MemWrite = '1'` và `DataAdr(7 downto 0) = X"58"` (`DMEM[88]`), thanh ghi `success_reg` được bật lên `'1'` và `success_data` chốt giá trị `WriteData(7 downto 0)` (`0x0C`).
- **Bộ chọn hiển thị LED (`SW(2 downto 0)`)**: Xuất 5 chế độ hiển thị khác nhau ra 8 LED (`LD7..LD0`) giúp quan sát trực tiếp kết quả trên board.

---

## 4. Kết quả đạt được

### 4.1. Kết quả mô phỏng hệ thống (`top_tb.vhd`)
Theo log mô phỏng (`BTL_TKS.sim/sim_1/behav/xsim/simulate.log`), testbench `top_tb` đạt kết quả **PASS hoàn toàn**:
- **6/6 lần ghi bộ nhớ dữ liệu (`MemWrite`) đều chính xác**:
  - `DMEM[64] = 3` (tại `55 ns`)
  - `DMEM[68] = 5` (tại `75 ns`)
  - `DMEM[72] = 7` (tại `95 ns`)
  - `DMEM[76] = 9` (tại `115 ns`)
  - `DMEM[84] = 24` (tại `395 ns` — tổng mảng)
  - `DMEM[88] = 12` (tại `405 ns` — kết quả cuối)
- **50/50 chu kỳ** khớp hoàn toàn với mô hình tham chiếu (`TOP_TB PASSED: 6/6 writes correct (Array Sum = 24, Final Result = 12), 50 cycles matched the reference model`).

### 4.2. Testbench mức ZedBoard (`arm_tb.vhd`)
`arm_tb.vhd` đã được cập nhật để kiểm tra tự động:
- Sau khi nhả `RST_BTN` `450 ns`, kiểm tra đủ cả 8 tổ hợp `SW(2 downto 0)` từ `"000"` đến `"111"`.
- Kiểm tra thay đổi `SW(7 downto 3) <= "10101"` không làm sai lệch LED.
- Nhấn `RST_BTN <= '1'` trong `25 ns`, xác nhận các thanh ghi về `0x00` và `PC` về `0x00` (`Instr` trở về lệnh đầu `E04F000F`).
- Nhả `RST_BTN` lần 2 và xác nhận chương trình chạy lại ra đúng kết quả ban đầu.

---

## 5. Hướng dẫn thao tác & kiểm tra trên ZedBoard

Sau khi nạp bitstream xuống ZedBoard:
- **Nút nhấn**: `BTNC` (chân `P16`) là nút Reset (`RST_BTN`).
- **Công tắc**: `SW2, SW1, SW0` (`SW[2:0]`) chọn chế độ hiển thị; `SW[7:3]` không ảnh hưởng.
- **Đèn LED**: `LD7` là bit cao nhất (`LEDS[7]`), `LD0` là bit thấp nhất (`LEDS[0]`).

### 5 bước kiểm tra nhanh trên board
1. **Nhấn giữ `BTNC`, gạt `SW[2:0] = 010`** *(Kiểm tra trạng thái Reset & lệnh đầu `E04F000F`)*:
   - Đèn sáng: **LD3, LD2, LD1, LD0** (`0x0F`). Sau đó **nhả `BTNC`** để CPU chạy (hoàn tất trong < 1 µs).
2. **Nhả `BTNC`, gạt `SW[2:0] = 000`** *(Kiểm tra cờ thành công & `DMEM[88] = 12`)*:
   - Đèn sáng: **LD7, LD3, LD2** (`0x8C`).
3. **Gạt `SW[2:0] = 001`** *(Kiểm tra địa chỉ `PC` dừng tại `B END`)*:
   - Đèn sáng: **LD6, LD5, LD2** (`0x64`).
4. **Gạt `SW[2:0] = 010`** *(Kiểm tra byte thấp của lệnh cuối `EAFFFFFE`)*:
   - Đèn sáng: **LD7, LD6, LD5, LD4, LD3, LD2, LD1** — chỉ **LD0 tắt** (`0xFE`).
5. **Gạt `SW[2:0] = 011`** *(Kiểm tra byte cao của lệnh cuối `EAFFFFFE`)*:
   - Đèn sáng: **LD7, LD6, LD5, LD3, LD1** (`0xEA`).
   - *(Mở rộng: Gạt `SW[2:0] = 100` để xem riêng giá trị `12` thuần túy → **LD3, LD2** sáng = `0x0C`; các chế độ `101`, `110`, `111` quay về giống `000` = `0x8C`.)*
