// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Dec 23 20:27:34 2026
// Host        : trung running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               C:/Users/ADMIN/BTL_TKS/BTL_TKS.sim/sim_1/impl/timing/xsim/arm_tb_time_impl.v
// Design      : top_zedboard
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module RAM32M_UNIQ_BASE_
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD1
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD12
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD2
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD3
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD5
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD6
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD7
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD8
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD9
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32X1D_UNIQ_BASE_
   (DPO,
    SPO,
    A0,
    A1,
    A2,
    A3,
    A4,
    D,
    DPRA0,
    DPRA1,
    DPRA2,
    DPRA3,
    DPRA4,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input D;
  input DPRA0;
  input DPRA1;
  input DPRA2;
  input DPRA3;
  input DPRA4;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire D;
  wire DPO;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire SPO;
  wire WCLK;
  wire WE;

  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    DP
       (.CLK(WCLK),
        .I(D),
        .O(DPO),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    SP
       (.CLK(WCLK),
        .I(D),
        .O(SPO),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
endmodule

module RAM32X1D_HD10
   (DPO,
    SPO,
    A0,
    A1,
    A2,
    A3,
    A4,
    D,
    DPRA0,
    DPRA1,
    DPRA2,
    DPRA3,
    DPRA4,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input D;
  input DPRA0;
  input DPRA1;
  input DPRA2;
  input DPRA3;
  input DPRA4;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire D;
  wire DPO;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire SPO;
  wire WCLK;
  wire WE;

  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    DP
       (.CLK(WCLK),
        .I(D),
        .O(DPO),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    SP
       (.CLK(WCLK),
        .I(D),
        .O(SPO),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
endmodule

module RAM32X1D_HD11
   (DPO,
    SPO,
    A0,
    A1,
    A2,
    A3,
    A4,
    D,
    DPRA0,
    DPRA1,
    DPRA2,
    DPRA3,
    DPRA4,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input D;
  input DPRA0;
  input DPRA1;
  input DPRA2;
  input DPRA3;
  input DPRA4;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire D;
  wire DPO;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire SPO;
  wire WCLK;
  wire WE;

  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    DP
       (.CLK(WCLK),
        .I(D),
        .O(DPO),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    SP
       (.CLK(WCLK),
        .I(D),
        .O(SPO),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
endmodule

module RAM32X1D_HD4
   (DPO,
    SPO,
    A0,
    A1,
    A2,
    A3,
    A4,
    D,
    DPRA0,
    DPRA1,
    DPRA2,
    DPRA3,
    DPRA4,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input D;
  input DPRA0;
  input DPRA1;
  input DPRA2;
  input DPRA3;
  input DPRA4;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire D;
  wire DPO;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire SPO;
  wire WCLK;
  wire WE;

  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    DP
       (.CLK(WCLK),
        .I(D),
        .O(DPO),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    SP
       (.CLK(WCLK),
        .I(D),
        .O(SPO),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WE(WE));
endmodule

module RAM64X1S_UNIQ_BASE_
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD13
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD14
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD15
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD16
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD17
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD18
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD19
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD20
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD21
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD22
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD23
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD24
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD25
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD26
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD27
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD28
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD29
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD30
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD31
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD32
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD33
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD34
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD35
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD36
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD37
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD38
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD39
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD40
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD41
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD42
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module RAM64X1S_HD43
   (O,
    A0,
    A1,
    A2,
    A3,
    A4,
    A5,
    D,
    WCLK,
    WE);
  output O;
  input A0;
  input A1;
  input A2;
  input A3;
  input A4;
  input A5;
  input D;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire D;
  wire O;
  wire WCLK;
  wire WE;
  wire NLW_SP_WADR6_UNCONNECTED;
  wire NLW_SP_WADR7_UNCONNECTED;

  RAMS64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b11),
    .RAM_ADDRESS_SPACE(2'b11)) 
    SP
       (.ADR0(A0),
        .ADR1(A1),
        .ADR2(A2),
        .ADR3(A3),
        .ADR4(A4),
        .ADR5(A5),
        .CLK(WCLK),
        .I(D),
        .O(O),
        .WADR6(NLW_SP_WADR6_UNCONNECTED),
        .WADR7(NLW_SP_WADR7_UNCONNECTED),
        .WE(WE));
endmodule

module alu
   (S,
    \q_reg[2] ,
    \q_reg[2]_0 ,
    \q_reg[2]_1 ,
    \q_reg[2]_2 ,
    \q_reg[2]_3 ,
    \q_reg[2]_4 ,
    \q_reg[5] ,
    RA1,
    plusOp,
    mem_reg_r1_0_15_0_5_i_22,
    rd10,
    mem_reg_r1_0_15_24_29_i_8,
    SrcA,
    mem_reg_r1_0_15_0_5_i_18,
    wd,
    mem_reg_r1_0_15_0_5_i_18_0,
    mem_reg_r1_0_15_0_5_i_22_0,
    mem_reg_r1_0_15_0_5_i_22_1,
    mem_reg_r1_0_15_0_5_i_22_2,
    mem_reg_r1_0_15_0_5_i_22_3,
    mem_reg_r1_0_15_0_5_i_22_4,
    mem_reg_r1_0_15_0_5_i_18_1,
    mem_reg_r1_0_15_0_5_i_18_2,
    mem_reg_r1_0_15_0_5_i_18_3,
    mem_reg_r1_0_15_0_5_i_18_4,
    Q,
    mem_reg_r1_0_15_0_5_i_18_5,
    mem_reg_r1_0_15_0_5_i_18_6,
    mem_reg_r1_0_15_0_5_i_18_7,
    mem_reg_r1_0_15_0_5_i_18_8,
    mem_reg_r1_0_15_0_5_i_18_9,
    mem_reg_r1_0_15_0_5_i_18_10);
  output [3:0]S;
  output [3:0]\q_reg[2] ;
  output [3:0]\q_reg[2]_0 ;
  output [3:0]\q_reg[2]_1 ;
  output [3:0]\q_reg[2]_2 ;
  output [3:0]\q_reg[2]_3 ;
  output [3:0]\q_reg[2]_4 ;
  output [3:0]\q_reg[5] ;
  input [0:0]RA1;
  input [1:0]plusOp;
  input mem_reg_r1_0_15_0_5_i_22;
  input [1:0]rd10;
  input mem_reg_r1_0_15_24_29_i_8;
  input [29:0]SrcA;
  input mem_reg_r1_0_15_0_5_i_18;
  input [27:0]wd;
  input mem_reg_r1_0_15_0_5_i_18_0;
  input mem_reg_r1_0_15_0_5_i_22_0;
  input mem_reg_r1_0_15_0_5_i_22_1;
  input mem_reg_r1_0_15_0_5_i_22_2;
  input mem_reg_r1_0_15_0_5_i_22_3;
  input mem_reg_r1_0_15_0_5_i_22_4;
  input mem_reg_r1_0_15_0_5_i_18_1;
  input mem_reg_r1_0_15_0_5_i_18_2;
  input mem_reg_r1_0_15_0_5_i_18_3;
  input mem_reg_r1_0_15_0_5_i_18_4;
  input [3:0]Q;
  input mem_reg_r1_0_15_0_5_i_18_5;
  input mem_reg_r1_0_15_0_5_i_18_6;
  input mem_reg_r1_0_15_0_5_i_18_7;
  input mem_reg_r1_0_15_0_5_i_18_8;
  input mem_reg_r1_0_15_0_5_i_18_9;
  input mem_reg_r1_0_15_0_5_i_18_10;

  wire [3:0]Q;
  wire [0:0]RA1;
  wire [3:0]S;
  wire [29:0]SrcA;
  wire mem_reg_r1_0_15_0_5_i_18;
  wire mem_reg_r1_0_15_0_5_i_18_0;
  wire mem_reg_r1_0_15_0_5_i_18_1;
  wire mem_reg_r1_0_15_0_5_i_18_10;
  wire mem_reg_r1_0_15_0_5_i_18_2;
  wire mem_reg_r1_0_15_0_5_i_18_3;
  wire mem_reg_r1_0_15_0_5_i_18_4;
  wire mem_reg_r1_0_15_0_5_i_18_5;
  wire mem_reg_r1_0_15_0_5_i_18_6;
  wire mem_reg_r1_0_15_0_5_i_18_7;
  wire mem_reg_r1_0_15_0_5_i_18_8;
  wire mem_reg_r1_0_15_0_5_i_18_9;
  wire mem_reg_r1_0_15_0_5_i_22;
  wire mem_reg_r1_0_15_0_5_i_22_0;
  wire mem_reg_r1_0_15_0_5_i_22_1;
  wire mem_reg_r1_0_15_0_5_i_22_2;
  wire mem_reg_r1_0_15_0_5_i_22_3;
  wire mem_reg_r1_0_15_0_5_i_22_4;
  wire mem_reg_r1_0_15_24_29_i_8;
  wire [1:0]plusOp;
  wire [3:0]\q_reg[2] ;
  wire [3:0]\q_reg[2]_0 ;
  wire [3:0]\q_reg[2]_1 ;
  wire [3:0]\q_reg[2]_2 ;
  wire [3:0]\q_reg[2]_3 ;
  wire [3:0]\q_reg[2]_4 ;
  wire [3:0]\q_reg[5] ;
  wire [1:0]rd10;
  wire [27:0]wd;

  LUT5 #(
    .INIT(32'h55556566)) 
    mem_reg_r1_0_15_0_5_i_28
       (.I0(SrcA[3]),
        .I1(mem_reg_r1_0_15_0_5_i_18_1),
        .I2(wd[1]),
        .I3(mem_reg_r1_0_15_0_5_i_18),
        .I4(mem_reg_r1_0_15_0_5_i_18_2),
        .O(\q_reg[5] [3]));
  LUT6 #(
    .INIT(64'h5555555566656566)) 
    mem_reg_r1_0_15_0_5_i_29
       (.I0(SrcA[2]),
        .I1(mem_reg_r1_0_15_0_5_i_18_3),
        .I2(mem_reg_r1_0_15_0_5_i_18_4),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(mem_reg_r1_0_15_0_5_i_18_5),
        .O(\q_reg[5] [2]));
  LUT6 #(
    .INIT(64'h555555555559556A)) 
    mem_reg_r1_0_15_0_5_i_30
       (.I0(SrcA[1]),
        .I1(wd[0]),
        .I2(mem_reg_r1_0_15_0_5_i_18_0),
        .I3(mem_reg_r1_0_15_0_5_i_18_6),
        .I4(mem_reg_r1_0_15_0_5_i_18_7),
        .I5(mem_reg_r1_0_15_0_5_i_18_8),
        .O(\q_reg[5] [1]));
  LUT6 #(
    .INIT(64'h55555555AA6AAA5A)) 
    mem_reg_r1_0_15_0_5_i_31
       (.I0(SrcA[0]),
        .I1(Q[3]),
        .I2(mem_reg_r1_0_15_0_5_i_18_9),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(mem_reg_r1_0_15_0_5_i_18_10),
        .O(\q_reg[5] [0]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_0_5_i_36
       (.I0(SrcA[6]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[4]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_4 [3]));
  LUT6 #(
    .INIT(64'h077707770777F888)) 
    mem_reg_r1_0_15_0_5_i_37
       (.I0(RA1),
        .I1(plusOp[0]),
        .I2(mem_reg_r1_0_15_0_5_i_22),
        .I3(rd10[0]),
        .I4(mem_reg_r1_0_15_0_5_i_22_1),
        .I5(mem_reg_r1_0_15_0_5_i_22_2),
        .O(\q_reg[2]_4 [2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_0_5_i_38
       (.I0(SrcA[5]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[3]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_4 [1]));
  LUT6 #(
    .INIT(64'h555555555559556A)) 
    mem_reg_r1_0_15_0_5_i_39
       (.I0(SrcA[4]),
        .I1(wd[2]),
        .I2(mem_reg_r1_0_15_0_5_i_18_0),
        .I3(mem_reg_r1_0_15_0_5_i_22_3),
        .I4(mem_reg_r1_0_15_0_5_i_18),
        .I5(mem_reg_r1_0_15_0_5_i_22_4),
        .O(\q_reg[2]_4 [0]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_13
       (.I0(SrcA[14]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[12]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_2 [3]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_14
       (.I0(SrcA[13]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[11]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_2 [2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_15
       (.I0(SrcA[12]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[10]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_2 [1]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_16
       (.I0(SrcA[11]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[9]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_2 [0]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_21
       (.I0(SrcA[18]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[16]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_1 [3]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_22
       (.I0(SrcA[17]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[15]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_1 [2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_23
       (.I0(SrcA[16]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[14]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_1 [1]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_12_17_i_24
       (.I0(SrcA[15]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[13]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_1 [0]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_18_23_i_12
       (.I0(SrcA[22]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[20]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_0 [3]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_18_23_i_13
       (.I0(SrcA[21]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[19]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_0 [2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_18_23_i_14
       (.I0(SrcA[20]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[18]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_0 [1]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_18_23_i_15
       (.I0(SrcA[19]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[17]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_0 [0]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_13
       (.I0(SrcA[26]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[24]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2] [3]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_14
       (.I0(SrcA[25]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[23]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2] [2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_15
       (.I0(SrcA[24]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[22]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2] [1]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_16
       (.I0(SrcA[23]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[21]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2] [0]));
  LUT5 #(
    .INIT(32'h0777F888)) 
    mem_reg_r1_0_15_24_29_i_20
       (.I0(RA1),
        .I1(plusOp[1]),
        .I2(mem_reg_r1_0_15_0_5_i_22),
        .I3(rd10[1]),
        .I4(mem_reg_r1_0_15_24_29_i_8),
        .O(S[3]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_21
       (.I0(SrcA[29]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[27]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(S[2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_22
       (.I0(SrcA[28]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[26]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(S[1]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_24_29_i_23
       (.I0(SrcA[27]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[25]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(S[0]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_6_11_i_12
       (.I0(SrcA[10]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[8]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_3 [3]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_6_11_i_13
       (.I0(SrcA[9]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[7]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_3 [2]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_6_11_i_14
       (.I0(SrcA[8]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[6]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_3 [1]));
  LUT5 #(
    .INIT(32'h555556A6)) 
    mem_reg_r1_0_15_6_11_i_15
       (.I0(SrcA[7]),
        .I1(mem_reg_r1_0_15_0_5_i_18),
        .I2(wd[5]),
        .I3(mem_reg_r1_0_15_0_5_i_18_0),
        .I4(mem_reg_r1_0_15_0_5_i_22_0),
        .O(\q_reg[2]_3 [0]));
endmodule

module arm
   (wd,
    O,
    mem_reg_r1_0_15_0_5_i_39,
    LEDS_OBUF,
    E,
    data7,
    \q_reg[3] ,
    p_0_in,
    cpu_clk,
    Q,
    \LEDS_OBUF[6]_inst_i_1 ,
    SW_IBUF,
    \LEDS[4] ,
    \LEDS[7] ,
    \LEDS[3] ,
    \LEDS[5] ,
    \LEDS_OBUF[7]_inst_i_1 ,
    \LEDS[5]_0 ,
    \LEDS_OBUF[2]_inst_i_3 ,
    \LEDS[6] ,
    success_reg_reg,
    \sum_data_reg[0] ,
    rd,
    \LEDS[7]_0 );
  output [31:0]wd;
  output [1:0]O;
  output [3:0]mem_reg_r1_0_15_0_5_i_39;
  output [7:0]LEDS_OBUF;
  output [0:0]E;
  output [0:0]data7;
  output [0:0]\q_reg[3] ;
  output [5:0]p_0_in;
  input cpu_clk;
  input [0:0]Q;
  input [6:0]\LEDS_OBUF[6]_inst_i_1 ;
  input [2:0]SW_IBUF;
  input \LEDS[4] ;
  input \LEDS[7] ;
  input \LEDS[3] ;
  input \LEDS[5] ;
  input [7:0]\LEDS_OBUF[7]_inst_i_1 ;
  input \LEDS[5]_0 ;
  input \LEDS_OBUF[2]_inst_i_3 ;
  input \LEDS[6] ;
  input success_reg_reg;
  input \sum_data_reg[0] ;
  input [31:0]rd;
  input \LEDS[7]_0 ;

  wire [0:0]E;
  wire \LEDS[3] ;
  wire \LEDS[4] ;
  wire \LEDS[5] ;
  wire \LEDS[5]_0 ;
  wire \LEDS[6] ;
  wire \LEDS[7] ;
  wire \LEDS[7]_0 ;
  wire [7:0]LEDS_OBUF;
  wire \LEDS_OBUF[2]_inst_i_3 ;
  wire [6:0]\LEDS_OBUF[6]_inst_i_1 ;
  wire [7:0]\LEDS_OBUF[7]_inst_i_1 ;
  wire [1:0]O;
  wire [0:0]Q;
  wire [2:0]SW_IBUF;
  wire c_n_1;
  wire c_n_2;
  wire c_n_3;
  wire c_n_4;
  wire c_n_5;
  wire cpu_clk;
  wire [0:0]data7;
  wire dp_n_38;
  wire dp_n_39;
  wire dp_n_40;
  wire dp_n_41;
  wire dp_n_42;
  wire dp_n_43;
  wire dp_n_44;
  wire dp_n_45;
  wire dp_n_46;
  wire dp_n_47;
  wire dp_n_48;
  wire dp_n_49;
  wire dp_n_50;
  wire dp_n_51;
  wire dp_n_52;
  wire dp_n_53;
  wire dp_n_54;
  wire dp_n_55;
  wire dp_n_56;
  wire dp_n_57;
  wire dp_n_58;
  wire dp_n_59;
  wire dp_n_60;
  wire dp_n_61;
  wire dp_n_79;
  wire [3:0]mem_reg_r1_0_15_0_5_i_39;
  wire [5:0]p_0_in;
  wire \pl/p_2_in ;
  wire [0:0]\q_reg[3] ;
  wire [31:0]rd;
  wire success_reg_reg;
  wire \sum_data_reg[0] ;
  wire [31:0]wd;

  controller c
       (.\Flags[2]_i_2 ({dp_n_42,dp_n_43,dp_n_44,dp_n_45}),
        .\Flags[2]_i_2_0 (mem_reg_r1_0_15_0_5_i_39),
        .\Flags[2]_i_2_1 (O),
        .\Flags[2]_i_2_2 ({dp_n_38,dp_n_39,dp_n_40,dp_n_41}),
        .\Flags_reg[2] (dp_n_79),
        .\Flags_reg[2]_0 ({dp_n_50,dp_n_51,dp_n_52,dp_n_53}),
        .\Flags_reg[2]_1 ({dp_n_54,dp_n_55,dp_n_56,dp_n_57}),
        .\Flags_reg[2]_2 ({dp_n_58,dp_n_59,dp_n_60,dp_n_61}),
        .O({dp_n_46,dp_n_47,dp_n_48,dp_n_49}),
        .Q(Q),
        .cpu_clk(cpu_clk),
        .mem_reg_r1_0_15_0_5_i_22(c_n_2),
        .mem_reg_r1_0_15_12_17_i_7(c_n_3),
        .mem_reg_r1_0_15_12_17_i_8(c_n_1),
        .mem_reg_r1_0_15_24_29_i_7(c_n_4),
        .mem_reg_r1_0_15_24_29_i_8(c_n_5),
        .p_2_in(\pl/p_2_in ));
  datapath dp
       (.E(E),
        .\Flags_reg[2] (dp_n_79),
        .\Flags_reg[2]_0 (c_n_1),
        .\Flags_reg[2]_1 (c_n_3),
        .\Flags_reg[2]_2 (c_n_2),
        .\Flags_reg[2]_3 (c_n_5),
        .\Flags_reg[2]_4 (c_n_4),
        .\LEDS[3] (\LEDS[3] ),
        .\LEDS[4] (\LEDS[4] ),
        .\LEDS[5] (\LEDS[5] ),
        .\LEDS[5]_0 (\LEDS[5]_0 ),
        .\LEDS[6] (\LEDS[6] ),
        .\LEDS[7] (\LEDS[7] ),
        .\LEDS[7]_0 (\LEDS[7]_0 ),
        .LEDS_OBUF(LEDS_OBUF),
        .\LEDS_OBUF[2]_inst_i_3 (\LEDS_OBUF[2]_inst_i_3 ),
        .\LEDS_OBUF[6]_inst_i_1 (\LEDS_OBUF[6]_inst_i_1 ),
        .\LEDS_OBUF[7]_inst_i_1 (\LEDS_OBUF[7]_inst_i_1 ),
        .O({dp_n_46,dp_n_47,dp_n_48,dp_n_49}),
        .Q(Q),
        .SW_IBUF(SW_IBUF),
        .cpu_clk(cpu_clk),
        .data7(data7),
        .mem_reg_r1_0_15_0_5_i_39(mem_reg_r1_0_15_0_5_i_39),
        .mem_reg_r1_0_15_12_17_i_16({dp_n_42,dp_n_43,dp_n_44,dp_n_45}),
        .mem_reg_r1_0_15_18_23_i_15({dp_n_50,dp_n_51,dp_n_52,dp_n_53}),
        .mem_reg_r1_0_15_24_29_i_16({dp_n_54,dp_n_55,dp_n_56,dp_n_57}),
        .mem_reg_r1_0_15_24_29_i_23({dp_n_58,dp_n_59,dp_n_60,dp_n_61}),
        .mem_reg_r1_0_15_6_11_i_15({dp_n_38,dp_n_39,dp_n_40,dp_n_41}),
        .p_0_in(p_0_in),
        .p_2_in(\pl/p_2_in ),
        .\q_reg[3] (\q_reg[3] ),
        .\q_reg[6] (O),
        .rd(rd),
        .success_reg_reg(success_reg_reg),
        .\sum_data_reg[0] (\sum_data_reg[0] ),
        .wd(wd));
endmodule

module controller
   (p_2_in,
    mem_reg_r1_0_15_12_17_i_8,
    mem_reg_r1_0_15_0_5_i_22,
    mem_reg_r1_0_15_12_17_i_7,
    mem_reg_r1_0_15_24_29_i_7,
    mem_reg_r1_0_15_24_29_i_8,
    \Flags_reg[2] ,
    cpu_clk,
    Q,
    O,
    \Flags[2]_i_2 ,
    \Flags[2]_i_2_0 ,
    \Flags[2]_i_2_1 ,
    \Flags[2]_i_2_2 ,
    \Flags_reg[2]_0 ,
    \Flags_reg[2]_1 ,
    \Flags_reg[2]_2 );
  output p_2_in;
  output mem_reg_r1_0_15_12_17_i_8;
  output mem_reg_r1_0_15_0_5_i_22;
  output mem_reg_r1_0_15_12_17_i_7;
  output mem_reg_r1_0_15_24_29_i_7;
  output mem_reg_r1_0_15_24_29_i_8;
  input \Flags_reg[2] ;
  input cpu_clk;
  input [0:0]Q;
  input [3:0]O;
  input [3:0]\Flags[2]_i_2 ;
  input [3:0]\Flags[2]_i_2_0 ;
  input [1:0]\Flags[2]_i_2_1 ;
  input [3:0]\Flags[2]_i_2_2 ;
  input [3:0]\Flags_reg[2]_0 ;
  input [3:0]\Flags_reg[2]_1 ;
  input [3:0]\Flags_reg[2]_2 ;

  wire [3:0]\Flags[2]_i_2 ;
  wire [3:0]\Flags[2]_i_2_0 ;
  wire [1:0]\Flags[2]_i_2_1 ;
  wire [3:0]\Flags[2]_i_2_2 ;
  wire \Flags_reg[2] ;
  wire [3:0]\Flags_reg[2]_0 ;
  wire [3:0]\Flags_reg[2]_1 ;
  wire [3:0]\Flags_reg[2]_2 ;
  wire [3:0]O;
  wire [0:0]Q;
  wire cpu_clk;
  wire mem_reg_r1_0_15_0_5_i_22;
  wire mem_reg_r1_0_15_12_17_i_7;
  wire mem_reg_r1_0_15_12_17_i_8;
  wire mem_reg_r1_0_15_24_29_i_7;
  wire mem_reg_r1_0_15_24_29_i_8;
  wire p_2_in;

  pc_logic pl
       (.\Flags[2]_i_2 (\Flags[2]_i_2 ),
        .\Flags[2]_i_2_0 (\Flags[2]_i_2_0 ),
        .\Flags[2]_i_2_1 (\Flags[2]_i_2_1 ),
        .\Flags[2]_i_2_2 (\Flags[2]_i_2_2 ),
        .\Flags_reg[2]_0 (\Flags_reg[2] ),
        .\Flags_reg[2]_1 (\Flags_reg[2]_0 ),
        .\Flags_reg[2]_2 (\Flags_reg[2]_1 ),
        .\Flags_reg[2]_3 (\Flags_reg[2]_2 ),
        .O(O),
        .Q(Q),
        .cpu_clk(cpu_clk),
        .mem_reg_r1_0_15_0_5_i_22(mem_reg_r1_0_15_0_5_i_22),
        .mem_reg_r1_0_15_12_17_i_7(mem_reg_r1_0_15_12_17_i_7),
        .mem_reg_r1_0_15_12_17_i_8(mem_reg_r1_0_15_12_17_i_8),
        .mem_reg_r1_0_15_24_29_i_7(mem_reg_r1_0_15_24_29_i_7),
        .mem_reg_r1_0_15_24_29_i_8(mem_reg_r1_0_15_24_29_i_8),
        .p_2_in(p_2_in));
endmodule

module datapath
   (wd,
    \q_reg[6] ,
    mem_reg_r1_0_15_0_5_i_39,
    mem_reg_r1_0_15_6_11_i_15,
    mem_reg_r1_0_15_12_17_i_16,
    O,
    mem_reg_r1_0_15_18_23_i_15,
    mem_reg_r1_0_15_24_29_i_16,
    mem_reg_r1_0_15_24_29_i_23,
    LEDS_OBUF,
    E,
    data7,
    \q_reg[3] ,
    p_0_in,
    \Flags_reg[2] ,
    cpu_clk,
    \LEDS_OBUF[6]_inst_i_1 ,
    SW_IBUF,
    \LEDS[4] ,
    \LEDS[7] ,
    \LEDS[3] ,
    \LEDS[5] ,
    \LEDS_OBUF[7]_inst_i_1 ,
    \LEDS[5]_0 ,
    \LEDS_OBUF[2]_inst_i_3 ,
    \LEDS[6] ,
    success_reg_reg,
    \sum_data_reg[0] ,
    rd,
    p_2_in,
    \LEDS[7]_0 ,
    \Flags_reg[2]_0 ,
    \Flags_reg[2]_1 ,
    \Flags_reg[2]_2 ,
    \Flags_reg[2]_3 ,
    \Flags_reg[2]_4 ,
    Q);
  output [31:0]wd;
  output [1:0]\q_reg[6] ;
  output [3:0]mem_reg_r1_0_15_0_5_i_39;
  output [3:0]mem_reg_r1_0_15_6_11_i_15;
  output [3:0]mem_reg_r1_0_15_12_17_i_16;
  output [3:0]O;
  output [3:0]mem_reg_r1_0_15_18_23_i_15;
  output [3:0]mem_reg_r1_0_15_24_29_i_16;
  output [3:0]mem_reg_r1_0_15_24_29_i_23;
  output [7:0]LEDS_OBUF;
  output [0:0]E;
  output [0:0]data7;
  output [0:0]\q_reg[3] ;
  output [5:0]p_0_in;
  output \Flags_reg[2] ;
  input cpu_clk;
  input [6:0]\LEDS_OBUF[6]_inst_i_1 ;
  input [2:0]SW_IBUF;
  input \LEDS[4] ;
  input \LEDS[7] ;
  input \LEDS[3] ;
  input \LEDS[5] ;
  input [7:0]\LEDS_OBUF[7]_inst_i_1 ;
  input \LEDS[5]_0 ;
  input \LEDS_OBUF[2]_inst_i_3 ;
  input \LEDS[6] ;
  input success_reg_reg;
  input \sum_data_reg[0] ;
  input [31:0]rd;
  input p_2_in;
  input \LEDS[7]_0 ;
  input \Flags_reg[2]_0 ;
  input \Flags_reg[2]_1 ;
  input \Flags_reg[2]_2 ;
  input \Flags_reg[2]_3 ;
  input \Flags_reg[2]_4 ;
  input [0:0]Q;

  wire [0:0]E;
  wire \Flags_reg[2] ;
  wire \Flags_reg[2]_0 ;
  wire \Flags_reg[2]_1 ;
  wire \Flags_reg[2]_2 ;
  wire \Flags_reg[2]_3 ;
  wire \Flags_reg[2]_4 ;
  wire [15:12]Instr;
  wire \LEDS[3] ;
  wire \LEDS[4] ;
  wire \LEDS[5] ;
  wire \LEDS[5]_0 ;
  wire \LEDS[6] ;
  wire \LEDS[7] ;
  wire \LEDS[7]_0 ;
  wire [7:0]LEDS_OBUF;
  wire \LEDS_OBUF[2]_inst_i_3 ;
  wire [6:0]\LEDS_OBUF[6]_inst_i_1 ;
  wire [7:0]\LEDS_OBUF[7]_inst_i_1 ;
  wire [3:0]O;
  wire [0:0]Q;
  wire [3:0]RA1;
  wire [3:0]RA2;
  wire [2:0]SW_IBUF;
  wire [30:0]SrcA;
  wire alu_inst_n_0;
  wire alu_inst_n_1;
  wire alu_inst_n_10;
  wire alu_inst_n_11;
  wire alu_inst_n_12;
  wire alu_inst_n_13;
  wire alu_inst_n_14;
  wire alu_inst_n_15;
  wire alu_inst_n_16;
  wire alu_inst_n_17;
  wire alu_inst_n_18;
  wire alu_inst_n_19;
  wire alu_inst_n_2;
  wire alu_inst_n_20;
  wire alu_inst_n_21;
  wire alu_inst_n_22;
  wire alu_inst_n_23;
  wire alu_inst_n_24;
  wire alu_inst_n_25;
  wire alu_inst_n_26;
  wire alu_inst_n_27;
  wire alu_inst_n_28;
  wire alu_inst_n_29;
  wire alu_inst_n_3;
  wire alu_inst_n_30;
  wire alu_inst_n_31;
  wire alu_inst_n_4;
  wire alu_inst_n_5;
  wire alu_inst_n_6;
  wire alu_inst_n_7;
  wire alu_inst_n_8;
  wire alu_inst_n_9;
  wire cpu_clk;
  wire [0:0]data7;
  wire [3:0]mem_reg_r1_0_15_0_5_i_39;
  wire [3:0]mem_reg_r1_0_15_12_17_i_16;
  wire [3:0]mem_reg_r1_0_15_18_23_i_15;
  wire [3:0]mem_reg_r1_0_15_24_29_i_16;
  wire [3:0]mem_reg_r1_0_15_24_29_i_23;
  wire [3:0]mem_reg_r1_0_15_6_11_i_15;
  wire [5:0]p_0_in;
  wire p_0_in__0;
  wire p_2_in;
  wire pcreg_n_100;
  wire pcreg_n_101;
  wire pcreg_n_102;
  wire pcreg_n_103;
  wire pcreg_n_104;
  wire pcreg_n_105;
  wire pcreg_n_106;
  wire pcreg_n_115;
  wire pcreg_n_151;
  wire pcreg_n_152;
  wire pcreg_n_153;
  wire pcreg_n_166;
  wire pcreg_n_167;
  wire pcreg_n_168;
  wire pcreg_n_169;
  wire pcreg_n_170;
  wire pcreg_n_171;
  wire pcreg_n_172;
  wire pcreg_n_98;
  wire pcreg_n_99;
  wire [31:6]plusOp;
  wire [6:2]q;
  wire [0:0]\q_reg[3] ;
  wire [1:0]\q_reg[6] ;
  wire [31:0]rd;
  wire [31:0]rd10;
  wire [31:0]rd20;
  wire rf_n_64;
  wire success_reg_reg;
  wire \sum_data_reg[0] ;
  wire [31:0]wd;
  wire [31:0]wd3;

  alu alu_inst
       (.Q({q[6:4],q[2]}),
        .RA1(RA1[3]),
        .S({alu_inst_n_0,alu_inst_n_1,alu_inst_n_2,alu_inst_n_3}),
        .SrcA({SrcA[30:7],SrcA[5:0]}),
        .mem_reg_r1_0_15_0_5_i_18(pcreg_n_101),
        .mem_reg_r1_0_15_0_5_i_18_0(pcreg_n_100),
        .mem_reg_r1_0_15_0_5_i_18_1(pcreg_n_103),
        .mem_reg_r1_0_15_0_5_i_18_10(pcreg_n_152),
        .mem_reg_r1_0_15_0_5_i_18_2(pcreg_n_153),
        .mem_reg_r1_0_15_0_5_i_18_3(pcreg_n_172),
        .mem_reg_r1_0_15_0_5_i_18_4(pcreg_n_167),
        .mem_reg_r1_0_15_0_5_i_18_5(pcreg_n_104),
        .mem_reg_r1_0_15_0_5_i_18_6(pcreg_n_170),
        .mem_reg_r1_0_15_0_5_i_18_7(pcreg_n_106),
        .mem_reg_r1_0_15_0_5_i_18_8(pcreg_n_105),
        .mem_reg_r1_0_15_0_5_i_18_9(pcreg_n_169),
        .mem_reg_r1_0_15_0_5_i_22(pcreg_n_166),
        .mem_reg_r1_0_15_0_5_i_22_0(pcreg_n_99),
        .mem_reg_r1_0_15_0_5_i_22_1(pcreg_n_115),
        .mem_reg_r1_0_15_0_5_i_22_2(pcreg_n_102),
        .mem_reg_r1_0_15_0_5_i_22_3(pcreg_n_168),
        .mem_reg_r1_0_15_0_5_i_22_4(pcreg_n_171),
        .mem_reg_r1_0_15_24_29_i_8(pcreg_n_98),
        .plusOp({plusOp[31],plusOp[6]}),
        .\q_reg[2] ({alu_inst_n_4,alu_inst_n_5,alu_inst_n_6,alu_inst_n_7}),
        .\q_reg[2]_0 ({alu_inst_n_8,alu_inst_n_9,alu_inst_n_10,alu_inst_n_11}),
        .\q_reg[2]_1 ({alu_inst_n_12,alu_inst_n_13,alu_inst_n_14,alu_inst_n_15}),
        .\q_reg[2]_2 ({alu_inst_n_16,alu_inst_n_17,alu_inst_n_18,alu_inst_n_19}),
        .\q_reg[2]_3 ({alu_inst_n_20,alu_inst_n_21,alu_inst_n_22,alu_inst_n_23}),
        .\q_reg[2]_4 ({alu_inst_n_24,alu_inst_n_25,alu_inst_n_26,alu_inst_n_27}),
        .\q_reg[5] ({alu_inst_n_28,alu_inst_n_29,alu_inst_n_30,alu_inst_n_31}),
        .rd10({rd10[31],rd10[6]}),
        .wd({wd[30:7],wd[5:3],wd[1]}));
  pc pcreg
       (.ADDRA(RA1),
        .ADDRC(RA2),
        .E(E),
        .\Flags_reg[2] (\Flags_reg[2] ),
        .\Flags_reg[2]_0 (\Flags_reg[2]_0 ),
        .\Flags_reg[2]_1 (\Flags_reg[2]_1 ),
        .\Flags_reg[2]_2 (\Flags_reg[2]_2 ),
        .\Flags_reg[2]_3 (\Flags_reg[2]_3 ),
        .\Flags_reg[2]_4 (\Flags_reg[2]_4 ),
        .\Flags_reg[2]_5 (rf_n_64),
        .Instr(Instr),
        .\LEDS[3] (\LEDS[3] ),
        .\LEDS[4] (\LEDS[4] ),
        .\LEDS[5] (\LEDS[5] ),
        .\LEDS[5]_0 (\LEDS[5]_0 ),
        .\LEDS[6] (\LEDS[6] ),
        .\LEDS[7] (\LEDS[7] ),
        .\LEDS[7]_0 (\LEDS[7]_0 ),
        .LEDS_OBUF(LEDS_OBUF),
        .\LEDS_OBUF[2]_inst_i_3_0 (\LEDS_OBUF[2]_inst_i_3 ),
        .\LEDS_OBUF[6]_inst_i_1_0 (\LEDS_OBUF[6]_inst_i_1 ),
        .\LEDS_OBUF[7]_inst_i_1_0 (\LEDS_OBUF[7]_inst_i_1 ),
        .O(\q_reg[6] ),
        .Q({q[6:4],q[2]}),
        .S({alu_inst_n_0,alu_inst_n_1,alu_inst_n_2,alu_inst_n_3}),
        .SW_IBUF(SW_IBUF),
        .cpu_bufg({SrcA[30:7],SrcA[5:0]}),
        .cpu_clk(cpu_clk),
        .data7(data7),
        .mem_reg_r1_0_15_0_5_i_39(mem_reg_r1_0_15_0_5_i_39),
        .mem_reg_r1_0_15_12_17_i_16(mem_reg_r1_0_15_12_17_i_16),
        .mem_reg_r1_0_15_12_17_i_24(O),
        .mem_reg_r1_0_15_18_23_i_15(mem_reg_r1_0_15_18_23_i_15),
        .mem_reg_r1_0_15_24_29_i_16(mem_reg_r1_0_15_24_29_i_16),
        .mem_reg_r1_0_15_24_29_i_23(mem_reg_r1_0_15_24_29_i_23),
        .mem_reg_r1_0_15_6_11_i_15(mem_reg_r1_0_15_6_11_i_15),
        .p_0_in(p_0_in),
        .p_0_in__0(p_0_in__0),
        .p_2_in(p_2_in),
        .\q_reg[0]_0 (Q),
        .\q_reg[11]_0 ({alu_inst_n_20,alu_inst_n_21,alu_inst_n_22,alu_inst_n_23}),
        .\q_reg[15]_0 ({alu_inst_n_16,alu_inst_n_17,alu_inst_n_18,alu_inst_n_19}),
        .\q_reg[19]_0 ({alu_inst_n_12,alu_inst_n_13,alu_inst_n_14,alu_inst_n_15}),
        .\q_reg[23]_0 ({alu_inst_n_8,alu_inst_n_9,alu_inst_n_10,alu_inst_n_11}),
        .\q_reg[27]_0 ({alu_inst_n_4,alu_inst_n_5,alu_inst_n_6,alu_inst_n_7}),
        .\q_reg[2]_0 (pcreg_n_101),
        .\q_reg[2]_1 (pcreg_n_105),
        .\q_reg[2]_2 (pcreg_n_168),
        .\q_reg[2]_3 (pcreg_n_172),
        .\q_reg[31]_0 ({plusOp[31],plusOp[6]}),
        .\q_reg[3]_0 (pcreg_n_115),
        .\q_reg[3]_1 (\q_reg[3] ),
        .\q_reg[3]_2 ({alu_inst_n_28,alu_inst_n_29,alu_inst_n_30,alu_inst_n_31}),
        .\q_reg[4]_0 (pcreg_n_151),
        .\q_reg[4]_1 (pcreg_n_152),
        .\q_reg[5]_0 (pcreg_n_102),
        .\q_reg[5]_1 (pcreg_n_103),
        .\q_reg[6]_0 (pcreg_n_100),
        .\q_reg[6]_1 (pcreg_n_153),
        .\q_reg[6]_2 (pcreg_n_166),
        .\q_reg[6]_3 (pcreg_n_170),
        .\q_reg[6]_4 (pcreg_n_171),
        .\q_reg[7]_0 (pcreg_n_98),
        .\q_reg[7]_1 (pcreg_n_99),
        .\q_reg[7]_2 (pcreg_n_104),
        .\q_reg[7]_3 (pcreg_n_106),
        .\q_reg[7]_4 (pcreg_n_167),
        .\q_reg[7]_5 (pcreg_n_169),
        .\q_reg[7]_6 ({alu_inst_n_24,alu_inst_n_25,alu_inst_n_26,alu_inst_n_27}),
        .rd(rd),
        .rd10(rd10),
        .rd20(rd20),
        .success_reg_reg(success_reg_reg),
        .\sum_data_reg[0] (\sum_data_reg[0] ),
        .wd(wd),
        .wd3(wd3));
  regfile rf
       (.ADDRA(RA1),
        .ADDRC(RA2),
        .\Flags_reg[2] (pcreg_n_151),
        .Instr(Instr),
        .Q(q[2]),
        .cpu_clk(cpu_clk),
        .p_0_in__0(p_0_in__0),
        .\q_reg[2] (rf_n_64),
        .rd10(rd10),
        .rd20(rd20),
        .wd3(wd3));
endmodule

module dmem
   (rd,
    cpu_clk,
    wd,
    data7,
    p_0_in);
  output [31:0]rd;
  input cpu_clk;
  input [31:0]wd;
  input [0:0]data7;
  input [5:0]p_0_in;

  wire cpu_clk;
  wire [0:0]data7;
  wire [5:0]p_0_in;
  wire [31:0]rd;
  wire [31:0]wd;

  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM64X1S_UNIQ_BASE_ mem_reg_0_63_0_0
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[0]),
        .O(rd[0]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM64X1S_HD13 mem_reg_0_63_10_10
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[10]),
        .O(rd[10]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM64X1S_HD14 mem_reg_0_63_11_11
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[11]),
        .O(rd[11]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM64X1S_HD15 mem_reg_0_63_12_12
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[12]),
        .O(rd[12]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM64X1S_HD16 mem_reg_0_63_13_13
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[13]),
        .O(rd[13]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM64X1S_HD17 mem_reg_0_63_14_14
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[14]),
        .O(rd[14]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM64X1S_HD18 mem_reg_0_63_15_15
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[15]),
        .O(rd[15]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM64X1S_HD19 mem_reg_0_63_16_16
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[16]),
        .O(rd[16]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM64X1S_HD20 mem_reg_0_63_17_17
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[17]),
        .O(rd[17]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM64X1S_HD21 mem_reg_0_63_18_18
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[18]),
        .O(rd[18]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM64X1S_HD22 mem_reg_0_63_19_19
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[19]),
        .O(rd[19]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM64X1S_HD23 mem_reg_0_63_1_1
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[1]),
        .O(rd[1]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM64X1S_HD24 mem_reg_0_63_20_20
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[20]),
        .O(rd[20]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM64X1S_HD25 mem_reg_0_63_21_21
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[21]),
        .O(rd[21]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM64X1S_HD26 mem_reg_0_63_22_22
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[22]),
        .O(rd[22]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM64X1S_HD27 mem_reg_0_63_23_23
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[23]),
        .O(rd[23]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM64X1S_HD28 mem_reg_0_63_24_24
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[24]),
        .O(rd[24]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM64X1S_HD29 mem_reg_0_63_25_25
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[25]),
        .O(rd[25]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM64X1S_HD30 mem_reg_0_63_26_26
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[26]),
        .O(rd[26]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM64X1S_HD31 mem_reg_0_63_27_27
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[27]),
        .O(rd[27]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM64X1S_HD32 mem_reg_0_63_28_28
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[28]),
        .O(rd[28]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM64X1S_HD33 mem_reg_0_63_29_29
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[29]),
        .O(rd[29]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM64X1S_HD34 mem_reg_0_63_2_2
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[2]),
        .O(rd[2]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM64X1S_HD35 mem_reg_0_63_30_30
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[30]),
        .O(rd[30]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM64X1S_HD36 mem_reg_0_63_31_31
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[31]),
        .O(rd[31]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM64X1S_HD37 mem_reg_0_63_3_3
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[3]),
        .O(rd[3]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM64X1S_HD38 mem_reg_0_63_4_4
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[4]),
        .O(rd[4]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1S_HD39 mem_reg_0_63_5_5
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[5]),
        .O(rd[5]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1S_HD40 mem_reg_0_63_6_6
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[6]),
        .O(rd[6]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1S_HD41 mem_reg_0_63_7_7
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[7]),
        .O(rd[7]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM64X1S_HD42 mem_reg_0_63_8_8
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[8]),
        .O(rd[8]),
        .WCLK(cpu_clk),
        .WE(data7));
  (* INIT = "64'h0000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "u_top/dmem_inst/mem_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM64X1S_HD43 mem_reg_0_63_9_9
       (.A0(p_0_in[0]),
        .A1(p_0_in[1]),
        .A2(p_0_in[2]),
        .A3(p_0_in[3]),
        .A4(p_0_in[4]),
        .A5(p_0_in[5]),
        .D(wd[9]),
        .O(rd[9]),
        .WCLK(cpu_clk),
        .WE(data7));
endmodule

module pc
   (wd,
    \q_reg[31]_0 ,
    Q,
    O,
    cpu_bufg,
    mem_reg_r1_0_15_0_5_i_39,
    mem_reg_r1_0_15_6_11_i_15,
    mem_reg_r1_0_15_12_17_i_16,
    mem_reg_r1_0_15_12_17_i_24,
    mem_reg_r1_0_15_18_23_i_15,
    mem_reg_r1_0_15_24_29_i_16,
    mem_reg_r1_0_15_24_29_i_23,
    \q_reg[7]_0 ,
    \q_reg[7]_1 ,
    \q_reg[6]_0 ,
    \q_reg[2]_0 ,
    \q_reg[5]_0 ,
    \q_reg[5]_1 ,
    \q_reg[7]_2 ,
    \q_reg[2]_1 ,
    \q_reg[7]_3 ,
    LEDS_OBUF,
    \q_reg[3]_0 ,
    E,
    data7,
    \q_reg[3]_1 ,
    wd3,
    \q_reg[4]_0 ,
    \q_reg[4]_1 ,
    \q_reg[6]_1 ,
    ADDRC,
    ADDRA,
    Instr,
    \q_reg[6]_2 ,
    \q_reg[7]_4 ,
    \q_reg[2]_2 ,
    \q_reg[7]_5 ,
    \q_reg[6]_3 ,
    \q_reg[6]_4 ,
    \q_reg[2]_3 ,
    p_0_in,
    p_0_in__0,
    \Flags_reg[2] ,
    rd20,
    \q_reg[3]_2 ,
    \q_reg[7]_6 ,
    \q_reg[11]_0 ,
    \q_reg[15]_0 ,
    \q_reg[19]_0 ,
    \q_reg[23]_0 ,
    \q_reg[27]_0 ,
    S,
    \LEDS_OBUF[6]_inst_i_1_0 ,
    SW_IBUF,
    \LEDS[4] ,
    \LEDS[7] ,
    \LEDS[3] ,
    \LEDS[5] ,
    \LEDS_OBUF[7]_inst_i_1_0 ,
    \LEDS[5]_0 ,
    \LEDS_OBUF[2]_inst_i_3_0 ,
    \LEDS[6] ,
    success_reg_reg,
    \sum_data_reg[0] ,
    rd,
    rd10,
    p_2_in,
    \LEDS[7]_0 ,
    \Flags_reg[2]_0 ,
    \Flags_reg[2]_1 ,
    \Flags_reg[2]_2 ,
    \Flags_reg[2]_3 ,
    \Flags_reg[2]_4 ,
    \Flags_reg[2]_5 ,
    cpu_clk,
    \q_reg[0]_0 );
  output [31:0]wd;
  output [1:0]\q_reg[31]_0 ;
  output [3:0]Q;
  output [1:0]O;
  output [29:0]cpu_bufg;
  output [3:0]mem_reg_r1_0_15_0_5_i_39;
  output [3:0]mem_reg_r1_0_15_6_11_i_15;
  output [3:0]mem_reg_r1_0_15_12_17_i_16;
  output [3:0]mem_reg_r1_0_15_12_17_i_24;
  output [3:0]mem_reg_r1_0_15_18_23_i_15;
  output [3:0]mem_reg_r1_0_15_24_29_i_16;
  output [3:0]mem_reg_r1_0_15_24_29_i_23;
  output \q_reg[7]_0 ;
  output \q_reg[7]_1 ;
  output \q_reg[6]_0 ;
  output \q_reg[2]_0 ;
  output \q_reg[5]_0 ;
  output \q_reg[5]_1 ;
  output \q_reg[7]_2 ;
  output \q_reg[2]_1 ;
  output \q_reg[7]_3 ;
  output [7:0]LEDS_OBUF;
  output \q_reg[3]_0 ;
  output [0:0]E;
  output [0:0]data7;
  output [0:0]\q_reg[3]_1 ;
  output [31:0]wd3;
  output \q_reg[4]_0 ;
  output \q_reg[4]_1 ;
  output \q_reg[6]_1 ;
  output [3:0]ADDRC;
  output [3:0]ADDRA;
  output [3:0]Instr;
  output \q_reg[6]_2 ;
  output \q_reg[7]_4 ;
  output \q_reg[2]_2 ;
  output \q_reg[7]_5 ;
  output \q_reg[6]_3 ;
  output \q_reg[6]_4 ;
  output \q_reg[2]_3 ;
  output [5:0]p_0_in;
  output p_0_in__0;
  output \Flags_reg[2] ;
  input [31:0]rd20;
  input [3:0]\q_reg[3]_2 ;
  input [3:0]\q_reg[7]_6 ;
  input [3:0]\q_reg[11]_0 ;
  input [3:0]\q_reg[15]_0 ;
  input [3:0]\q_reg[19]_0 ;
  input [3:0]\q_reg[23]_0 ;
  input [3:0]\q_reg[27]_0 ;
  input [3:0]S;
  input [6:0]\LEDS_OBUF[6]_inst_i_1_0 ;
  input [2:0]SW_IBUF;
  input \LEDS[4] ;
  input \LEDS[7] ;
  input \LEDS[3] ;
  input \LEDS[5] ;
  input [7:0]\LEDS_OBUF[7]_inst_i_1_0 ;
  input \LEDS[5]_0 ;
  input \LEDS_OBUF[2]_inst_i_3_0 ;
  input \LEDS[6] ;
  input success_reg_reg;
  input \sum_data_reg[0] ;
  input [31:0]rd;
  input [31:0]rd10;
  input p_2_in;
  input \LEDS[7]_0 ;
  input \Flags_reg[2]_0 ;
  input \Flags_reg[2]_1 ;
  input \Flags_reg[2]_2 ;
  input \Flags_reg[2]_3 ;
  input \Flags_reg[2]_4 ;
  input \Flags_reg[2]_5 ;
  input cpu_clk;
  input [0:0]\q_reg[0]_0 ;

  wire [3:0]ADDRA;
  wire [3:0]ADDRC;
  wire [0:0]E;
  wire \Flags[2]_i_2_n_0 ;
  wire \Flags[2]_i_6_n_0 ;
  wire \Flags_reg[2] ;
  wire \Flags_reg[2]_0 ;
  wire \Flags_reg[2]_1 ;
  wire \Flags_reg[2]_2 ;
  wire \Flags_reg[2]_3 ;
  wire \Flags_reg[2]_4 ;
  wire \Flags_reg[2]_5 ;
  wire [3:0]Instr;
  wire \LEDS[3] ;
  wire \LEDS[4] ;
  wire \LEDS[5] ;
  wire \LEDS[5]_0 ;
  wire \LEDS[6] ;
  wire \LEDS[7] ;
  wire \LEDS[7]_0 ;
  wire [7:0]LEDS_OBUF;
  wire \LEDS_OBUF[0]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_8_n_0 ;
  wire \LEDS_OBUF[0]_inst_i_9_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[1]_inst_i_8_n_0 ;
  wire \LEDS_OBUF[2]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[2]_inst_i_3_0 ;
  wire \LEDS_OBUF[2]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[2]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[2]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[2]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[2]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[3]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[3]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[3]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[3]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[3]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_8_n_0 ;
  wire \LEDS_OBUF[5]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[5]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_10_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_11_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_12_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_13_n_0 ;
  wire [6:0]\LEDS_OBUF[6]_inst_i_1_0 ;
  wire \LEDS_OBUF[6]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_5_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_8_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_9_n_0 ;
  wire [7:0]\LEDS_OBUF[7]_inst_i_1_0 ;
  wire \LEDS_OBUF[7]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_6_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_7_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_8_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_9_n_0 ;
  wire [1:0]O;
  wire [31:1]PC_int;
  wire [3:0]Q;
  wire [3:0]S;
  wire [2:0]SW_IBUF;
  wire [6:6]SrcA;
  wire [29:0]cpu_bufg;
  wire cpu_clk;
  wire [0:0]data7;
  wire mem_reg_0_63_10_10_i_2_n_0;
  wire mem_reg_0_63_14_14_i_2_n_0;
  wire mem_reg_0_63_18_18_i_2_n_0;
  wire mem_reg_0_63_22_22_i_2_n_0;
  wire mem_reg_0_63_26_26_i_2_n_0;
  wire mem_reg_r1_0_15_0_5_i_16_n_0;
  wire mem_reg_r1_0_15_0_5_i_18_n_0;
  wire mem_reg_r1_0_15_0_5_i_18_n_6;
  wire mem_reg_r1_0_15_0_5_i_18_n_7;
  wire mem_reg_r1_0_15_0_5_i_19_n_0;
  wire mem_reg_r1_0_15_0_5_i_20_n_0;
  wire mem_reg_r1_0_15_0_5_i_22_n_0;
  wire mem_reg_r1_0_15_0_5_i_23_n_0;
  wire [3:0]mem_reg_r1_0_15_0_5_i_39;
  wire mem_reg_r1_0_15_0_5_i_55_n_0;
  wire [3:0]mem_reg_r1_0_15_12_17_i_16;
  wire [3:0]mem_reg_r1_0_15_12_17_i_24;
  wire mem_reg_r1_0_15_12_17_i_7_n_0;
  wire mem_reg_r1_0_15_12_17_i_8_n_0;
  wire [3:0]mem_reg_r1_0_15_18_23_i_15;
  wire mem_reg_r1_0_15_18_23_i_7_n_0;
  wire [3:0]mem_reg_r1_0_15_24_29_i_16;
  wire [3:0]mem_reg_r1_0_15_24_29_i_23;
  wire mem_reg_r1_0_15_24_29_i_7_n_0;
  wire [3:0]mem_reg_r1_0_15_6_11_i_15;
  wire mem_reg_r1_0_15_6_11_i_7_n_0;
  wire [5:0]p_0_in;
  wire p_0_in__0;
  wire p_2_in;
  wire [30:2]plusOp;
  wire [31:0]q;
  wire \q[0]_i_1_n_0 ;
  wire \q[10]_i_1_n_0 ;
  wire \q[11]_i_1_n_0 ;
  wire \q[12]_i_1_n_0 ;
  wire \q[13]_i_1_n_0 ;
  wire \q[14]_i_1_n_0 ;
  wire \q[15]_i_1_n_0 ;
  wire \q[16]_i_1_n_0 ;
  wire \q[17]_i_1_n_0 ;
  wire \q[18]_i_1_n_0 ;
  wire \q[19]_i_1_n_0 ;
  wire \q[1]_i_1_n_0 ;
  wire \q[20]_i_1_n_0 ;
  wire \q[21]_i_1_n_0 ;
  wire \q[22]_i_1_n_0 ;
  wire \q[23]_i_1_n_0 ;
  wire \q[24]_i_1_n_0 ;
  wire \q[25]_i_1_n_0 ;
  wire \q[26]_i_1_n_0 ;
  wire \q[27]_i_1_n_0 ;
  wire \q[28]_i_1_n_0 ;
  wire \q[29]_i_1_n_0 ;
  wire \q[2]_i_1_n_0 ;
  wire \q[30]_i_1_n_0 ;
  wire \q[31]_i_1_n_0 ;
  wire \q[31]_i_3_n_0 ;
  wire \q[3]_i_1_n_0 ;
  wire \q[4]_i_1_n_0 ;
  wire \q[4]_i_3_n_0 ;
  wire \q[5]_i_1_n_0 ;
  wire \q[6]_i_1_n_0 ;
  wire \q[7]_i_1_n_0 ;
  wire \q[8]_i_1_n_0 ;
  wire \q[9]_i_1_n_0 ;
  wire [0:0]\q_reg[0]_0 ;
  wire [3:0]\q_reg[11]_0 ;
  wire \q_reg[12]_i_2_n_0 ;
  wire [3:0]\q_reg[15]_0 ;
  wire \q_reg[16]_i_2_n_0 ;
  wire [3:0]\q_reg[19]_0 ;
  wire \q_reg[20]_i_2_n_0 ;
  wire [3:0]\q_reg[23]_0 ;
  wire \q_reg[24]_i_2_n_0 ;
  wire [3:0]\q_reg[27]_0 ;
  wire \q_reg[28]_i_2_n_0 ;
  wire \q_reg[2]_0 ;
  wire \q_reg[2]_1 ;
  wire \q_reg[2]_2 ;
  wire \q_reg[2]_3 ;
  wire [1:0]\q_reg[31]_0 ;
  wire \q_reg[3]_0 ;
  wire [0:0]\q_reg[3]_1 ;
  wire [3:0]\q_reg[3]_2 ;
  wire \q_reg[4]_0 ;
  wire \q_reg[4]_1 ;
  wire \q_reg[4]_i_2_n_0 ;
  wire \q_reg[5]_0 ;
  wire \q_reg[5]_1 ;
  wire \q_reg[6]_0 ;
  wire \q_reg[6]_1 ;
  wire \q_reg[6]_2 ;
  wire \q_reg[6]_3 ;
  wire \q_reg[6]_4 ;
  wire \q_reg[7]_0 ;
  wire \q_reg[7]_1 ;
  wire \q_reg[7]_2 ;
  wire \q_reg[7]_3 ;
  wire \q_reg[7]_4 ;
  wire \q_reg[7]_5 ;
  wire [3:0]\q_reg[7]_6 ;
  wire \q_reg[8]_i_2_n_0 ;
  wire [31:0]rd;
  wire [31:0]rd10;
  wire [31:0]rd20;
  wire \success_data[5]_i_3_n_0 ;
  wire \success_data[7]_i_5_n_0 ;
  wire \success_data_reg[5]_i_2_n_0 ;
  wire \success_data_reg[7]_i_4_n_0 ;
  wire success_reg_reg;
  wire \sum_data_reg[0] ;
  wire [31:0]wd;
  wire [31:0]wd3;
  wire [2:0]NLW_mem_reg_0_63_10_10_i_2_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_0_63_14_14_i_2_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_0_63_18_18_i_2_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_0_63_22_22_i_2_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_0_63_26_26_i_2_CO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_63_30_30_i_2_CO_UNCONNECTED;
  wire [3:2]NLW_mem_reg_0_63_30_30_i_2_O_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_0_5_i_18_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_0_5_i_22_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_12_17_i_7_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_12_17_i_8_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_18_23_i_7_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_24_29_i_7_CO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_r1_0_15_24_29_i_8_CO_UNCONNECTED;
  wire [2:0]NLW_mem_reg_r1_0_15_6_11_i_7_CO_UNCONNECTED;
  wire [2:0]\NLW_q_reg[12]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_q_reg[16]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_q_reg[20]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_q_reg[24]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_q_reg[28]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_q_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_q_reg[31]_i_2_O_UNCONNECTED ;
  wire [2:0]\NLW_q_reg[4]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_q_reg[8]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_success_data_reg[5]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_success_data_reg[7]_i_4_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFF80FFFFFF800000)) 
    \Flags[2]_i_1 
       (.I0(\Flags[2]_i_2_n_0 ),
        .I1(\Flags_reg[2]_3 ),
        .I2(\Flags_reg[2]_4 ),
        .I3(\Flags_reg[2]_5 ),
        .I4(\Flags[2]_i_6_n_0 ),
        .I5(p_2_in),
        .O(\Flags_reg[2] ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \Flags[2]_i_2 
       (.I0(\Flags_reg[2]_0 ),
        .I1(\Flags_reg[2]_1 ),
        .I2(\Flags_reg[2]_2 ),
        .I3(\q_reg[4]_0 ),
        .I4(mem_reg_r1_0_15_0_5_i_18_n_7),
        .I5(mem_reg_r1_0_15_0_5_i_18_n_6),
        .O(\Flags[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00000002)) 
    \Flags[2]_i_6 
       (.I0(Q[3]),
        .I1(q[7]),
        .I2(q[3]),
        .I3(Q[0]),
        .I4(Q[2]),
        .O(\Flags[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFAAAE)) 
    \LEDS_OBUF[0]_inst_i_1 
       (.I0(\LEDS_OBUF[0]_inst_i_2_n_0 ),
        .I1(\LEDS_OBUF[6]_inst_i_1_0 [0]),
        .I2(SW_IBUF[0]),
        .I3(SW_IBUF[1]),
        .I4(\LEDS_OBUF[0]_inst_i_3_n_0 ),
        .I5(\LEDS_OBUF[0]_inst_i_4_n_0 ),
        .O(LEDS_OBUF[0]));
  LUT6 #(
    .INIT(64'h0808080808C80808)) 
    \LEDS_OBUF[0]_inst_i_2 
       (.I0(\LEDS_OBUF[0]_inst_i_5_n_0 ),
        .I1(\LEDS[4] ),
        .I2(SW_IBUF[0]),
        .I3(\LEDS_OBUF[7]_inst_i_7_n_0 ),
        .I4(Q[2]),
        .I5(\LEDS_OBUF[0]_inst_i_6_n_0 ),
        .O(\LEDS_OBUF[0]_inst_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0F00800000008000)) 
    \LEDS_OBUF[0]_inst_i_3 
       (.I0(\LEDS_OBUF[0]_inst_i_7_n_0 ),
        .I1(\LEDS_OBUF[0]_inst_i_8_n_0 ),
        .I2(SW_IBUF[0]),
        .I3(SW_IBUF[1]),
        .I4(SW_IBUF[2]),
        .I5(\LEDS_OBUF[6]_inst_i_8_n_0 ),
        .O(\LEDS_OBUF[0]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00F00000AACC0000)) 
    \LEDS_OBUF[0]_inst_i_4 
       (.I0(\LEDS_OBUF[0]_inst_i_9_n_0 ),
        .I1(q[0]),
        .I2(\LEDS_OBUF[7]_inst_i_1_0 [0]),
        .I3(SW_IBUF[1]),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[2]),
        .O(\LEDS_OBUF[0]_inst_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h000000002000000F)) 
    \LEDS_OBUF[0]_inst_i_5 
       (.I0(q[3]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(q[7]),
        .O(\LEDS_OBUF[0]_inst_i_5_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \LEDS_OBUF[0]_inst_i_6 
       (.I0(Q[3]),
        .I1(Q[0]),
        .O(\LEDS_OBUF[0]_inst_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h0100)) 
    \LEDS_OBUF[0]_inst_i_7 
       (.I0(Q[0]),
        .I1(q[3]),
        .I2(q[7]),
        .I3(Q[3]),
        .O(\LEDS_OBUF[0]_inst_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \LEDS_OBUF[0]_inst_i_8 
       (.I0(Q[2]),
        .I1(Q[1]),
        .O(\LEDS_OBUF[0]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h000000000A000E00)) 
    \LEDS_OBUF[0]_inst_i_9 
       (.I0(q[3]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .I5(q[7]),
        .O(\LEDS_OBUF[0]_inst_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \LEDS_OBUF[1]_inst_i_1 
       (.I0(\LEDS_OBUF[1]_inst_i_2_n_0 ),
        .I1(\LEDS_OBUF[1]_inst_i_3_n_0 ),
        .I2(\LEDS_OBUF[1]_inst_i_4_n_0 ),
        .I3(\LEDS_OBUF[1]_inst_i_5_n_0 ),
        .O(LEDS_OBUF[1]));
  LUT6 #(
    .INIT(64'h00000000CCF0EE00)) 
    \LEDS_OBUF[1]_inst_i_2 
       (.I0(\LEDS_OBUF[1]_inst_i_6_n_0 ),
        .I1(\LEDS_OBUF[1]_inst_i_7_n_0 ),
        .I2(q[1]),
        .I3(SW_IBUF[1]),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[2]),
        .O(\LEDS_OBUF[1]_inst_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \LEDS_OBUF[1]_inst_i_3 
       (.I0(\LEDS_OBUF[1]_inst_i_8_n_0 ),
        .I1(\LEDS[5]_0 ),
        .I2(\LEDS_OBUF[6]_inst_i_1_0 [1]),
        .I3(\LEDS_OBUF[7]_inst_i_4_n_0 ),
        .I4(\LEDS[5] ),
        .I5(\LEDS_OBUF[7]_inst_i_1_0 [1]),
        .O(\LEDS_OBUF[1]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0C440C4400040C00)) 
    \LEDS_OBUF[1]_inst_i_4 
       (.I0(Q[2]),
        .I1(\LEDS[7] ),
        .I2(q[3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(\LEDS_OBUF[1]_inst_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF000034040000)) 
    \LEDS_OBUF[1]_inst_i_5 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(q[3]),
        .I4(\LEDS[7] ),
        .I5(q[7]),
        .O(\LEDS_OBUF[1]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h000000000008000F)) 
    \LEDS_OBUF[1]_inst_i_6 
       (.I0(q[3]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(q[7]),
        .I4(Q[2]),
        .I5(Q[3]),
        .O(\LEDS_OBUF[1]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000001100003000)) 
    \LEDS_OBUF[1]_inst_i_7 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[0]),
        .I4(q[7]),
        .I5(q[3]),
        .O(\LEDS_OBUF[1]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hA0000C0000000000)) 
    \LEDS_OBUF[1]_inst_i_8 
       (.I0(SW_IBUF[0]),
        .I1(\q_reg[7]_5 ),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(\LEDS[4] ),
        .O(\LEDS_OBUF[1]_inst_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \LEDS_OBUF[1]_inst_i_9 
       (.I0(q[7]),
        .I1(q[3]),
        .I2(Q[0]),
        .O(\q_reg[7]_5 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF080)) 
    \LEDS_OBUF[2]_inst_i_1 
       (.I0(\LEDS_OBUF[3]_inst_i_3_n_0 ),
        .I1(Q[0]),
        .I2(\LEDS[3] ),
        .I3(\LEDS_OBUF[2]_inst_i_2_n_0 ),
        .I4(\LEDS_OBUF[2]_inst_i_3_n_0 ),
        .I5(\LEDS_OBUF[2]_inst_i_4_n_0 ),
        .O(LEDS_OBUF[2]));
  LUT5 #(
    .INIT(32'h00100000)) 
    \LEDS_OBUF[2]_inst_i_2 
       (.I0(q[7]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[2]),
        .O(\LEDS_OBUF[2]_inst_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF888)) 
    \LEDS_OBUF[2]_inst_i_3 
       (.I0(\LEDS[5] ),
        .I1(\LEDS_OBUF[7]_inst_i_1_0 [2]),
        .I2(\LEDS[5]_0 ),
        .I3(\LEDS_OBUF[6]_inst_i_1_0 [2]),
        .I4(\LEDS_OBUF[0]_inst_i_3_n_0 ),
        .I5(\LEDS_OBUF[2]_inst_i_5_n_0 ),
        .O(\LEDS_OBUF[2]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000CCF0EE00)) 
    \LEDS_OBUF[2]_inst_i_4 
       (.I0(\LEDS_OBUF[2]_inst_i_6_n_0 ),
        .I1(\LEDS_OBUF[6]_inst_i_9_n_0 ),
        .I2(Q[0]),
        .I3(SW_IBUF[1]),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[2]),
        .O(\LEDS_OBUF[2]_inst_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000020E0202)) 
    \LEDS_OBUF[2]_inst_i_5 
       (.I0(\LEDS_OBUF[2]_inst_i_7_n_0 ),
        .I1(q[3]),
        .I2(q[7]),
        .I3(Q[2]),
        .I4(\LEDS_OBUF[2]_inst_i_3_0 ),
        .I5(\LEDS_OBUF[0]_inst_i_6_n_0 ),
        .O(\LEDS_OBUF[2]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00100000000000C3)) 
    \LEDS_OBUF[2]_inst_i_6 
       (.I0(Q[0]),
        .I1(Q[3]),
        .I2(q[3]),
        .I3(q[7]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(\LEDS_OBUF[2]_inst_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h0000F808)) 
    \LEDS_OBUF[2]_inst_i_7 
       (.I0(SW_IBUF[1]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(SW_IBUF[0]),
        .I4(SW_IBUF[2]),
        .O(\LEDS_OBUF[2]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFF80)) 
    \LEDS_OBUF[3]_inst_i_1 
       (.I0(\LEDS[3] ),
        .I1(\LEDS_OBUF[3]_inst_i_3_n_0 ),
        .I2(Q[3]),
        .I3(\LEDS_OBUF[3]_inst_i_4_n_0 ),
        .I4(\LEDS_OBUF[3]_inst_i_5_n_0 ),
        .I5(\LEDS_OBUF[3]_inst_i_6_n_0 ),
        .O(LEDS_OBUF[3]));
  LUT4 #(
    .INIT(16'h0004)) 
    \LEDS_OBUF[3]_inst_i_3 
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(q[7]),
        .I3(q[3]),
        .O(\LEDS_OBUF[3]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000000)) 
    \LEDS_OBUF[3]_inst_i_4 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(q[7]),
        .I4(q[3]),
        .I5(\LEDS[7] ),
        .O(\LEDS_OBUF[3]_inst_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E4E4FF00)) 
    \LEDS_OBUF[3]_inst_i_5 
       (.I0(SW_IBUF[2]),
        .I1(q[3]),
        .I2(\LEDS_OBUF[7]_inst_i_1_0 [3]),
        .I3(\LEDS_OBUF[6]_inst_i_1_0 [3]),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[1]),
        .O(\LEDS_OBUF[3]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00F00000F0FE0000)) 
    \LEDS_OBUF[3]_inst_i_6 
       (.I0(\LEDS_OBUF[3]_inst_i_7_n_0 ),
        .I1(\q_reg[6]_1 ),
        .I2(\LEDS_OBUF[6]_inst_i_8_n_0 ),
        .I3(SW_IBUF[0]),
        .I4(SW_IBUF[1]),
        .I5(SW_IBUF[2]),
        .O(\LEDS_OBUF[3]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000010200000001)) 
    \LEDS_OBUF[3]_inst_i_7 
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(q[3]),
        .I4(q[7]),
        .I5(Q[3]),
        .O(\LEDS_OBUF[3]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000C00)) 
    \LEDS_OBUF[3]_inst_i_8 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(q[7]),
        .I5(q[3]),
        .O(\q_reg[6]_1 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFAABA)) 
    \LEDS_OBUF[4]_inst_i_1 
       (.I0(\LEDS_OBUF[4]_inst_i_2_n_0 ),
        .I1(\LEDS_OBUF[4]_inst_i_3_n_0 ),
        .I2(\LEDS[4] ),
        .I3(\LEDS_OBUF[4]_inst_i_5_n_0 ),
        .I4(\LEDS_OBUF[4]_inst_i_6_n_0 ),
        .I5(\LEDS_OBUF[4]_inst_i_7_n_0 ),
        .O(LEDS_OBUF[4]));
  LUT6 #(
    .INIT(64'h0000000000080000)) 
    \LEDS_OBUF[4]_inst_i_2 
       (.I0(Q[3]),
        .I1(SW_IBUF[1]),
        .I2(SW_IBUF[0]),
        .I3(\LEDS_OBUF[7]_inst_i_7_n_0 ),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(\LEDS_OBUF[4]_inst_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFF7)) 
    \LEDS_OBUF[4]_inst_i_3 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(q[7]),
        .I3(q[3]),
        .O(\LEDS_OBUF[4]_inst_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \LEDS_OBUF[4]_inst_i_5 
       (.I0(Q[1]),
        .I1(Q[2]),
        .O(\LEDS_OBUF[4]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00000000E4E4FF00)) 
    \LEDS_OBUF[4]_inst_i_6 
       (.I0(SW_IBUF[2]),
        .I1(Q[1]),
        .I2(\LEDS_OBUF[7]_inst_i_1_0 [4]),
        .I3(\LEDS_OBUF[6]_inst_i_1_0 [4]),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[1]),
        .O(\LEDS_OBUF[4]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0F000E000C000E00)) 
    \LEDS_OBUF[4]_inst_i_7 
       (.I0(\LEDS_OBUF[7]_inst_i_8_n_0 ),
        .I1(\LEDS_OBUF[6]_inst_i_9_n_0 ),
        .I2(SW_IBUF[0]),
        .I3(SW_IBUF[1]),
        .I4(SW_IBUF[2]),
        .I5(\LEDS_OBUF[4]_inst_i_8_n_0 ),
        .O(\LEDS_OBUF[4]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h003C000400340022)) 
    \LEDS_OBUF[4]_inst_i_8 
       (.I0(Q[0]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(q[7]),
        .I4(q[3]),
        .I5(Q[1]),
        .O(\LEDS_OBUF[4]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEAFFEAFFEA)) 
    \LEDS_OBUF[5]_inst_i_1 
       (.I0(\LEDS_OBUF[5]_inst_i_2_n_0 ),
        .I1(\LEDS[5]_0 ),
        .I2(\LEDS_OBUF[6]_inst_i_1_0 [5]),
        .I3(\LEDS_OBUF[7]_inst_i_4_n_0 ),
        .I4(\LEDS[5] ),
        .I5(\LEDS_OBUF[7]_inst_i_1_0 [5]),
        .O(LEDS_OBUF[5]));
  LUT6 #(
    .INIT(64'h00008888FFC00000)) 
    \LEDS_OBUF[5]_inst_i_2 
       (.I0(\LEDS_OBUF[5]_inst_i_5_n_0 ),
        .I1(SW_IBUF[1]),
        .I2(\LEDS_OBUF[4]_inst_i_3_n_0 ),
        .I3(Q[2]),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[2]),
        .O(\LEDS_OBUF[5]_inst_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0505030C000D070C)) 
    \LEDS_OBUF[5]_inst_i_5 
       (.I0(Q[3]),
        .I1(q[3]),
        .I2(q[7]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\LEDS_OBUF[5]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFCEC)) 
    \LEDS_OBUF[6]_inst_i_1 
       (.I0(\LEDS_OBUF[6]_inst_i_2_n_0 ),
        .I1(\LEDS_OBUF[6]_inst_i_3_n_0 ),
        .I2(\LEDS[6] ),
        .I3(\LEDS_OBUF[6]_inst_i_5_n_0 ),
        .I4(\LEDS_OBUF[6]_inst_i_6_n_0 ),
        .I5(\LEDS_OBUF[6]_inst_i_7_n_0 ),
        .O(LEDS_OBUF[6]));
  LUT6 #(
    .INIT(64'hEAFAAAFAEAEAAAEA)) 
    \LEDS_OBUF[6]_inst_i_10 
       (.I0(\LEDS_OBUF[6]_inst_i_11_n_0 ),
        .I1(\LEDS_OBUF[6]_inst_i_12_n_0 ),
        .I2(SW_IBUF[1]),
        .I3(SW_IBUF[2]),
        .I4(SW_IBUF[0]),
        .I5(\LEDS_OBUF[6]_inst_i_13_n_0 ),
        .O(\LEDS_OBUF[6]_inst_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h0000220020000000)) 
    \LEDS_OBUF[6]_inst_i_11 
       (.I0(\LEDS_OBUF[0]_inst_i_8_n_0 ),
        .I1(\LEDS_OBUF[7]_inst_i_7_n_0 ),
        .I2(SW_IBUF[0]),
        .I3(SW_IBUF[1]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(\LEDS_OBUF[6]_inst_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0010001000100000)) 
    \LEDS_OBUF[6]_inst_i_12 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(q[7]),
        .I4(q[3]),
        .I5(Q[1]),
        .O(\LEDS_OBUF[6]_inst_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h0000010000000C00)) 
    \LEDS_OBUF[6]_inst_i_13 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(q[7]),
        .I5(q[3]),
        .O(\LEDS_OBUF[6]_inst_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h0100)) 
    \LEDS_OBUF[6]_inst_i_2 
       (.I0(q[7]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[3]),
        .O(\LEDS_OBUF[6]_inst_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0808080808080008)) 
    \LEDS_OBUF[6]_inst_i_3 
       (.I0(Q[3]),
        .I1(SW_IBUF[0]),
        .I2(SW_IBUF[2]),
        .I3(Q[0]),
        .I4(\LEDS_OBUF[7]_inst_i_7_n_0 ),
        .I5(Q[2]),
        .O(\LEDS_OBUF[6]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0042006200600040)) 
    \LEDS_OBUF[6]_inst_i_5 
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(q[3]),
        .I3(q[7]),
        .I4(Q[0]),
        .I5(Q[1]),
        .O(\LEDS_OBUF[6]_inst_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF440011F04400)) 
    \LEDS_OBUF[6]_inst_i_6 
       (.I0(SW_IBUF[2]),
        .I1(Q[3]),
        .I2(\LEDS_OBUF[6]_inst_i_8_n_0 ),
        .I3(SW_IBUF[0]),
        .I4(SW_IBUF[1]),
        .I5(\LEDS_OBUF[6]_inst_i_9_n_0 ),
        .O(\LEDS_OBUF[6]_inst_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0B030800)) 
    \LEDS_OBUF[6]_inst_i_7 
       (.I0(SW_IBUF[2]),
        .I1(SW_IBUF[0]),
        .I2(SW_IBUF[1]),
        .I3(\LEDS_OBUF[7]_inst_i_1_0 [6]),
        .I4(\LEDS_OBUF[6]_inst_i_1_0 [6]),
        .I5(\LEDS_OBUF[6]_inst_i_10_n_0 ),
        .O(\LEDS_OBUF[6]_inst_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h00001000)) 
    \LEDS_OBUF[6]_inst_i_8 
       (.I0(q[3]),
        .I1(q[7]),
        .I2(Q[0]),
        .I3(Q[3]),
        .I4(Q[1]),
        .O(\LEDS_OBUF[6]_inst_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h0040000000000000)) 
    \LEDS_OBUF[6]_inst_i_9 
       (.I0(q[7]),
        .I1(q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(Q[0]),
        .O(\LEDS_OBUF[6]_inst_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFE)) 
    \LEDS_OBUF[7]_inst_i_1 
       (.I0(\LEDS[7]_0 ),
        .I1(\LEDS_OBUF[7]_inst_i_3_n_0 ),
        .I2(\LEDS_OBUF[7]_inst_i_4_n_0 ),
        .I3(\LEDS[7] ),
        .I4(Q[2]),
        .I5(\LEDS_OBUF[7]_inst_i_6_n_0 ),
        .O(LEDS_OBUF[7]));
  LUT5 #(
    .INIT(32'h38000800)) 
    \LEDS_OBUF[7]_inst_i_3 
       (.I0(\LEDS_OBUF[7]_inst_i_1_0 [7]),
        .I1(SW_IBUF[2]),
        .I2(SW_IBUF[1]),
        .I3(SW_IBUF[0]),
        .I4(q[3]),
        .O(\LEDS_OBUF[7]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000000)) 
    \LEDS_OBUF[7]_inst_i_4 
       (.I0(Q[1]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(\LEDS_OBUF[7]_inst_i_7_n_0 ),
        .I4(SW_IBUF[0]),
        .I5(SW_IBUF[1]),
        .O(\LEDS_OBUF[7]_inst_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00FC00CCAA000000)) 
    \LEDS_OBUF[7]_inst_i_6 
       (.I0(\LEDS_OBUF[7]_inst_i_8_n_0 ),
        .I1(q[7]),
        .I2(\LEDS_OBUF[7]_inst_i_9_n_0 ),
        .I3(SW_IBUF[2]),
        .I4(SW_IBUF[1]),
        .I5(SW_IBUF[0]),
        .O(\LEDS_OBUF[7]_inst_i_6_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \LEDS_OBUF[7]_inst_i_7 
       (.I0(q[3]),
        .I1(q[7]),
        .O(\LEDS_OBUF[7]_inst_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \LEDS_OBUF[7]_inst_i_8 
       (.I0(Q[3]),
        .I1(q[7]),
        .I2(q[3]),
        .I3(Q[0]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(\LEDS_OBUF[7]_inst_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \LEDS_OBUF[7]_inst_i_9 
       (.I0(Q[0]),
        .I1(Q[3]),
        .O(\LEDS_OBUF[7]_inst_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0200031200100000)) 
    mem_reg_0_63_0_0_i_1
       (.I0(q[3]),
        .I1(q[7]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[0]),
        .O(data7));
  LUT4 #(
    .INIT(16'hEEFC)) 
    mem_reg_0_63_0_0_i_2
       (.I0(O[0]),
        .I1(\q_reg[4]_1 ),
        .I2(rd10[2]),
        .I3(\q_reg[4]_0 ),
        .O(p_0_in[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_0_0_i_3
       (.I0(O[1]),
        .I1(\q_reg[4]_0 ),
        .I2(rd10[3]),
        .O(p_0_in[1]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_63_0_0_i_4
       (.I0(mem_reg_r1_0_15_0_5_i_39[0]),
        .I1(\q_reg[4]_0 ),
        .I2(rd10[4]),
        .I3(\q_reg[4]_1 ),
        .O(p_0_in[2]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_63_0_0_i_5
       (.I0(mem_reg_r1_0_15_0_5_i_39[1]),
        .I1(\q_reg[4]_0 ),
        .I2(rd10[5]),
        .I3(\q_reg[4]_1 ),
        .O(p_0_in[3]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_63_0_0_i_6
       (.I0(mem_reg_r1_0_15_0_5_i_39[2]),
        .I1(\q_reg[4]_0 ),
        .I2(rd10[6]),
        .I3(\q_reg[4]_1 ),
        .O(p_0_in[4]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_0_63_0_0_i_7
       (.I0(mem_reg_r1_0_15_0_5_i_39[3]),
        .I1(\q_reg[4]_0 ),
        .I2(rd10[7]),
        .I3(\q_reg[4]_1 ),
        .O(p_0_in[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_10_10_i_1
       (.I0(plusOp[10]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[10]),
        .O(wd[10]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mem_reg_0_63_10_10_i_2
       (.CI(\success_data_reg[7]_i_4_n_0 ),
        .CO({mem_reg_0_63_10_10_i_2_n_0,NLW_mem_reg_0_63_10_10_i_2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[13:10]),
        .S(q[13:10]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_11_11_i_1
       (.I0(plusOp[11]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[11]),
        .O(wd[11]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_12_12_i_1
       (.I0(plusOp[12]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[12]),
        .O(wd[12]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_13_13_i_1
       (.I0(plusOp[13]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[13]),
        .O(wd[13]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_14_14_i_1
       (.I0(plusOp[14]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[14]),
        .O(wd[14]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mem_reg_0_63_14_14_i_2
       (.CI(mem_reg_0_63_10_10_i_2_n_0),
        .CO({mem_reg_0_63_14_14_i_2_n_0,NLW_mem_reg_0_63_14_14_i_2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[17:14]),
        .S(q[17:14]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_15_15_i_1
       (.I0(plusOp[15]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[15]),
        .O(wd[15]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_16_16_i_1
       (.I0(plusOp[16]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[16]),
        .O(wd[16]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_17_17_i_1
       (.I0(plusOp[17]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[17]),
        .O(wd[17]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_18_18_i_1
       (.I0(plusOp[18]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[18]),
        .O(wd[18]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mem_reg_0_63_18_18_i_2
       (.CI(mem_reg_0_63_14_14_i_2_n_0),
        .CO({mem_reg_0_63_18_18_i_2_n_0,NLW_mem_reg_0_63_18_18_i_2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[21:18]),
        .S(q[21:18]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_19_19_i_1
       (.I0(plusOp[19]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[19]),
        .O(wd[19]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_20_20_i_1
       (.I0(plusOp[20]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[20]),
        .O(wd[20]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_21_21_i_1
       (.I0(plusOp[21]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[21]),
        .O(wd[21]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_22_22_i_1
       (.I0(plusOp[22]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[22]),
        .O(wd[22]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mem_reg_0_63_22_22_i_2
       (.CI(mem_reg_0_63_18_18_i_2_n_0),
        .CO({mem_reg_0_63_22_22_i_2_n_0,NLW_mem_reg_0_63_22_22_i_2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[25:22]),
        .S(q[25:22]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_23_23_i_1
       (.I0(plusOp[23]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[23]),
        .O(wd[23]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_24_24_i_1
       (.I0(plusOp[24]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[24]),
        .O(wd[24]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_25_25_i_1
       (.I0(plusOp[25]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[25]),
        .O(wd[25]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_26_26_i_1
       (.I0(plusOp[26]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[26]),
        .O(wd[26]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mem_reg_0_63_26_26_i_2
       (.CI(mem_reg_0_63_22_22_i_2_n_0),
        .CO({mem_reg_0_63_26_26_i_2_n_0,NLW_mem_reg_0_63_26_26_i_2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(plusOp[29:26]),
        .S(q[29:26]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_27_27_i_1
       (.I0(plusOp[27]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[27]),
        .O(wd[27]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_28_28_i_1
       (.I0(plusOp[28]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[28]),
        .O(wd[28]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_29_29_i_1
       (.I0(plusOp[29]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[29]),
        .O(wd[29]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_30_30_i_1
       (.I0(plusOp[30]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[30]),
        .O(wd[30]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mem_reg_0_63_30_30_i_2
       (.CI(mem_reg_0_63_26_26_i_2_n_0),
        .CO(NLW_mem_reg_0_63_30_30_i_2_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_mem_reg_0_63_30_30_i_2_O_UNCONNECTED[3:2],\q_reg[31]_0 [1],plusOp[30]}),
        .S({1'b0,1'b0,q[31:30]}));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_31_31_i_1
       (.I0(\q_reg[31]_0 [1]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[31]),
        .O(wd[31]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_8_8_i_1
       (.I0(plusOp[8]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[8]),
        .O(wd[8]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_63_9_9_i_1
       (.I0(plusOp[9]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[9]),
        .O(wd[9]));
  LUT6 #(
    .INIT(64'hFBFBFBFBFFABFBBF)) 
    mem_reg_r1_0_15_0_5_i_1
       (.I0(q[7]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(q[3]),
        .I4(Q[3]),
        .I5(Q[1]),
        .O(p_0_in__0));
  LUT6 #(
    .INIT(64'h00420004006A0015)) 
    mem_reg_r1_0_15_0_5_i_10
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(q[7]),
        .I4(Q[0]),
        .I5(q[3]),
        .O(ADDRA[1]));
  LUT6 #(
    .INIT(64'h0107010208080801)) 
    mem_reg_r1_0_15_0_5_i_11
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(q[7]),
        .I3(q[3]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(ADDRA[0]));
  LUT6 #(
    .INIT(64'h0000000000003040)) 
    mem_reg_r1_0_15_0_5_i_12
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[0]),
        .I4(q[7]),
        .I5(q[3]),
        .O(Instr[3]));
  LUT6 #(
    .INIT(64'h0005060A0F050000)) 
    mem_reg_r1_0_15_0_5_i_13
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(q[7]),
        .I3(q[3]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(Instr[2]));
  LUT6 #(
    .INIT(64'h00070032009F00BC)) 
    mem_reg_r1_0_15_0_5_i_14
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(q[7]),
        .I4(q[3]),
        .I5(Q[3]),
        .O(Instr[1]));
  LUT6 #(
    .INIT(64'h01080D01010E0C00)) 
    mem_reg_r1_0_15_0_5_i_15
       (.I0(Q[1]),
        .I1(q[3]),
        .I2(q[7]),
        .I3(Q[3]),
        .I4(Q[2]),
        .I5(Q[0]),
        .O(Instr[0]));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    mem_reg_r1_0_15_0_5_i_16
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(Q[0]),
        .I4(q[7]),
        .I5(q[3]),
        .O(mem_reg_r1_0_15_0_5_i_16_n_0));
  LUT5 #(
    .INIT(32'hFEFFFFFF)) 
    mem_reg_r1_0_15_0_5_i_17
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(q[7]),
        .I3(q[3]),
        .I4(Q[3]),
        .O(\q_reg[4]_0 ));
  CARRY4 mem_reg_r1_0_15_0_5_i_18
       (.CI(1'b0),
        .CO({mem_reg_r1_0_15_0_5_i_18_n_0,NLW_mem_reg_r1_0_15_0_5_i_18_CO_UNCONNECTED[2:0]}),
        .CYINIT(mem_reg_r1_0_15_0_5_i_23_n_0),
        .DI(cpu_bufg[3:0]),
        .O({O,mem_reg_r1_0_15_0_5_i_18_n_6,mem_reg_r1_0_15_0_5_i_18_n_7}),
        .S(\q_reg[3]_2 ));
  LUT6 #(
    .INIT(64'hFFFBFFFFFFFFFF5F)) 
    mem_reg_r1_0_15_0_5_i_19
       (.I0(q[3]),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(q[7]),
        .I4(Q[1]),
        .I5(Q[2]),
        .O(mem_reg_r1_0_15_0_5_i_19_n_0));
  LUT6 #(
    .INIT(64'hFFFF88F888F888F8)) 
    mem_reg_r1_0_15_0_5_i_2
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[1]),
        .I2(rd10[1]),
        .I3(\q_reg[4]_0 ),
        .I4(mem_reg_r1_0_15_0_5_i_18_n_6),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[1]));
  LUT6 #(
    .INIT(64'h000000000000E000)) 
    mem_reg_r1_0_15_0_5_i_20
       (.I0(rd10[2]),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(q[3]),
        .I4(q[7]),
        .I5(\LEDS_OBUF[4]_inst_i_5_n_0 ),
        .O(mem_reg_r1_0_15_0_5_i_20_n_0));
  LUT6 #(
    .INIT(64'h0100000000000000)) 
    mem_reg_r1_0_15_0_5_i_21
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(q[7]),
        .I3(q[3]),
        .I4(Q[3]),
        .I5(Q[0]),
        .O(\q_reg[4]_1 ));
  CARRY4 mem_reg_r1_0_15_0_5_i_22
       (.CI(mem_reg_r1_0_15_0_5_i_18_n_0),
        .CO({mem_reg_r1_0_15_0_5_i_22_n_0,NLW_mem_reg_r1_0_15_0_5_i_22_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({cpu_bufg[6],SrcA,cpu_bufg[5:4]}),
        .O(mem_reg_r1_0_15_0_5_i_39),
        .S(\q_reg[7]_6 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFF8F8FBF8)) 
    mem_reg_r1_0_15_0_5_i_23
       (.I0(\q_reg[6]_0 ),
        .I1(wd[0]),
        .I2(\q_reg[2]_1 ),
        .I3(\q_reg[7]_3 ),
        .I4(Q[3]),
        .I5(\LEDS_OBUF[7]_inst_i_8_n_0 ),
        .O(mem_reg_r1_0_15_0_5_i_23_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_24
       (.I0(rd10[3]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[3]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[3]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_25
       (.I0(rd10[2]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[2]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[2]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_26
       (.I0(rd10[1]),
        .I1(\q_reg[6]_2 ),
        .I2(q[1]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[1]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_27
       (.I0(rd10[0]),
        .I1(\q_reg[6]_2 ),
        .I2(q[0]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[0]));
  LUT6 #(
    .INIT(64'hFFFF88F888F888F8)) 
    mem_reg_r1_0_15_0_5_i_3
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[0]),
        .I2(rd10[0]),
        .I3(\q_reg[4]_0 ),
        .I4(mem_reg_r1_0_15_0_5_i_18_n_7),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[0]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_32
       (.I0(rd10[7]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[7]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[6]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_33
       (.I0(rd10[6]),
        .I1(\q_reg[6]_2 ),
        .I2(\q_reg[31]_0 [0]),
        .I3(ADDRA[3]),
        .O(SrcA));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_34
       (.I0(rd10[5]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[5]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[5]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_0_5_i_35
       (.I0(rd10[4]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[4]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[4]));
  LUT6 #(
    .INIT(64'hFFFF88F888F888F8)) 
    mem_reg_r1_0_15_0_5_i_4
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[3]),
        .I2(rd10[3]),
        .I3(\q_reg[4]_0 ),
        .I4(O[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[3]));
  LUT5 #(
    .INIT(32'h10000000)) 
    mem_reg_r1_0_15_0_5_i_40
       (.I0(Q[3]),
        .I1(q[7]),
        .I2(q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\q_reg[6]_0 ));
  LUT6 #(
    .INIT(64'h0000000D00000000)) 
    mem_reg_r1_0_15_0_5_i_41
       (.I0(Q[0]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(q[7]),
        .I5(q[3]),
        .O(\q_reg[2]_1 ));
  LUT4 #(
    .INIT(16'h0001)) 
    mem_reg_r1_0_15_0_5_i_42
       (.I0(q[7]),
        .I1(Q[0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .O(\q_reg[7]_3 ));
  LUT6 #(
    .INIT(64'hFFFDFDFDFFFFFFFE)) 
    mem_reg_r1_0_15_0_5_i_43
       (.I0(Q[3]),
        .I1(q[3]),
        .I2(q[7]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\q_reg[6]_2 ));
  LUT6 #(
    .INIT(64'h00000080005F0000)) 
    mem_reg_r1_0_15_0_5_i_44
       (.I0(Q[2]),
        .I1(wd[3]),
        .I2(q[3]),
        .I3(q[7]),
        .I4(Q[3]),
        .I5(Q[1]),
        .O(\q_reg[5]_1 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    mem_reg_r1_0_15_0_5_i_45
       (.I0(Q[0]),
        .I1(q[3]),
        .I2(q[7]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\q_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h0000000008040004)) 
    mem_reg_r1_0_15_0_5_i_46
       (.I0(Q[0]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(q[3]),
        .I5(q[7]),
        .O(\q_reg[2]_3 ));
  LUT3 #(
    .INIT(8'hFE)) 
    mem_reg_r1_0_15_0_5_i_47
       (.I0(q[7]),
        .I1(q[3]),
        .I2(Q[2]),
        .O(\q_reg[7]_4 ));
  LUT6 #(
    .INIT(64'hFF10FFFFFF101010)) 
    mem_reg_r1_0_15_0_5_i_48
       (.I0(q[7]),
        .I1(\LEDS_OBUF[0]_inst_i_6_n_0 ),
        .I2(\LEDS_OBUF[0]_inst_i_8_n_0 ),
        .I3(\q_reg[6]_0 ),
        .I4(wd[2]),
        .I5(\q_reg[2]_0 ),
        .O(\q_reg[7]_2 ));
  LUT6 #(
    .INIT(64'h0001000200030102)) 
    mem_reg_r1_0_15_0_5_i_49
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(q[7]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(q[3]),
        .O(\q_reg[6]_3 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    mem_reg_r1_0_15_0_5_i_5
       (.I0(mem_reg_r1_0_15_0_5_i_20_n_0),
        .I1(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I2(rd[2]),
        .I3(O[0]),
        .I4(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[2]));
  LUT6 #(
    .INIT(64'h0100000011000500)) 
    mem_reg_r1_0_15_0_5_i_50
       (.I0(q[7]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(Q[0]),
        .I5(q[3]),
        .O(\q_reg[7]_1 ));
  LUT6 #(
    .INIT(64'h0212000003120020)) 
    mem_reg_r1_0_15_0_5_i_51
       (.I0(q[3]),
        .I1(q[7]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(\q_reg[3]_0 ));
  LUT6 #(
    .INIT(64'hFFFFEFEECFCCEFEE)) 
    mem_reg_r1_0_15_0_5_i_52
       (.I0(\q_reg[2]_0 ),
        .I1(mem_reg_r1_0_15_0_5_i_55_n_0),
        .I2(Q[2]),
        .I3(\LEDS_OBUF[0]_inst_i_7_n_0 ),
        .I4(wd[6]),
        .I5(\q_reg[6]_0 ),
        .O(\q_reg[5]_0 ));
  LUT6 #(
    .INIT(64'h0000008800000C00)) 
    mem_reg_r1_0_15_0_5_i_53
       (.I0(Q[0]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(q[7]),
        .I5(q[3]),
        .O(\q_reg[2]_2 ));
  LUT5 #(
    .INIT(32'h00000002)) 
    mem_reg_r1_0_15_0_5_i_54
       (.I0(Q[3]),
        .I1(q[7]),
        .I2(q[3]),
        .I3(Q[0]),
        .I4(Q[1]),
        .O(\q_reg[6]_4 ));
  LUT4 #(
    .INIT(16'h0004)) 
    mem_reg_r1_0_15_0_5_i_55
       (.I0(Q[1]),
        .I1(Q[3]),
        .I2(q[7]),
        .I3(q[3]),
        .O(mem_reg_r1_0_15_0_5_i_55_n_0));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_0_5_i_6
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[5]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[5]),
        .I4(mem_reg_r1_0_15_0_5_i_39[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[5]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_0_5_i_7
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[4]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[4]),
        .I4(mem_reg_r1_0_15_0_5_i_39[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[4]));
  LUT6 #(
    .INIT(64'h0000000000007001)) 
    mem_reg_r1_0_15_0_5_i_8
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[0]),
        .I4(q[7]),
        .I5(q[3]),
        .O(ADDRA[3]));
  LUT6 #(
    .INIT(64'h0002002A0042000B)) 
    mem_reg_r1_0_15_0_5_i_9
       (.I0(Q[3]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(q[7]),
        .I4(q[3]),
        .I5(Q[0]),
        .O(ADDRA[2]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_12_17_i_1
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[13]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[13]),
        .I4(mem_reg_r1_0_15_12_17_i_16[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[13]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_10
       (.I0(rd10[14]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[14]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[13]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_11
       (.I0(rd10[13]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[13]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[12]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_12
       (.I0(rd10[12]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[12]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[11]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_17
       (.I0(rd10[19]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[19]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[18]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_18
       (.I0(rd10[18]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[18]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[17]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_19
       (.I0(rd10[17]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[17]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[16]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_12_17_i_2
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[12]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[12]),
        .I4(mem_reg_r1_0_15_12_17_i_16[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[12]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_20
       (.I0(rd10[16]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[16]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[15]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_12_17_i_3
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[15]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[15]),
        .I4(mem_reg_r1_0_15_12_17_i_16[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[15]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_12_17_i_4
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[14]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[14]),
        .I4(mem_reg_r1_0_15_12_17_i_16[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[14]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_12_17_i_5
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[17]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[17]),
        .I4(mem_reg_r1_0_15_12_17_i_24[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[17]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_12_17_i_6
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[16]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[16]),
        .I4(mem_reg_r1_0_15_12_17_i_24[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[16]));
  CARRY4 mem_reg_r1_0_15_12_17_i_7
       (.CI(mem_reg_r1_0_15_6_11_i_7_n_0),
        .CO({mem_reg_r1_0_15_12_17_i_7_n_0,NLW_mem_reg_r1_0_15_12_17_i_7_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(cpu_bufg[14:11]),
        .O(mem_reg_r1_0_15_12_17_i_16),
        .S(\q_reg[15]_0 ));
  CARRY4 mem_reg_r1_0_15_12_17_i_8
       (.CI(mem_reg_r1_0_15_12_17_i_7_n_0),
        .CO({mem_reg_r1_0_15_12_17_i_8_n_0,NLW_mem_reg_r1_0_15_12_17_i_8_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(cpu_bufg[18:15]),
        .O(mem_reg_r1_0_15_12_17_i_24),
        .S(\q_reg[19]_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_12_17_i_9
       (.I0(rd10[15]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[15]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[14]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_18_23_i_1
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[19]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[19]),
        .I4(mem_reg_r1_0_15_12_17_i_24[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[19]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_18_23_i_10
       (.I0(rd10[21]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[21]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[20]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_18_23_i_11
       (.I0(rd10[20]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[20]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[19]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_18_23_i_2
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[18]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[18]),
        .I4(mem_reg_r1_0_15_12_17_i_24[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[18]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_18_23_i_3
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[21]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[21]),
        .I4(mem_reg_r1_0_15_18_23_i_15[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[21]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_18_23_i_4
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[20]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[20]),
        .I4(mem_reg_r1_0_15_18_23_i_15[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[20]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_18_23_i_5
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[23]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[23]),
        .I4(mem_reg_r1_0_15_18_23_i_15[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[23]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_18_23_i_6
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[22]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[22]),
        .I4(mem_reg_r1_0_15_18_23_i_15[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[22]));
  CARRY4 mem_reg_r1_0_15_18_23_i_7
       (.CI(mem_reg_r1_0_15_12_17_i_8_n_0),
        .CO({mem_reg_r1_0_15_18_23_i_7_n_0,NLW_mem_reg_r1_0_15_18_23_i_7_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(cpu_bufg[22:19]),
        .O(mem_reg_r1_0_15_18_23_i_15),
        .S(\q_reg[23]_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_18_23_i_8
       (.I0(rd10[23]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[23]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[22]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_18_23_i_9
       (.I0(rd10[22]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[22]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[21]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_24_29_i_1
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[25]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[25]),
        .I4(mem_reg_r1_0_15_24_29_i_16[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[25]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_10
       (.I0(rd10[26]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[26]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[25]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_11
       (.I0(rd10[25]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[25]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[24]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_12
       (.I0(rd10[24]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[24]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[23]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_17
       (.I0(rd10[30]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[30]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[29]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_18
       (.I0(rd10[29]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[29]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[28]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_19
       (.I0(rd10[28]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[28]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[27]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_24_29_i_2
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[24]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[24]),
        .I4(mem_reg_r1_0_15_24_29_i_16[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[24]));
  LUT6 #(
    .INIT(64'hEFEEEFFFEAEEEAAA)) 
    mem_reg_r1_0_15_24_29_i_24
       (.I0(\q_reg[7]_1 ),
        .I1(\q_reg[6]_0 ),
        .I2(\q_reg[31]_0 [1]),
        .I3(\success_data[7]_i_5_n_0 ),
        .I4(rd20[31]),
        .I5(\q_reg[2]_0 ),
        .O(\q_reg[7]_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_24_29_i_3
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[27]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[27]),
        .I4(mem_reg_r1_0_15_24_29_i_16[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[27]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_24_29_i_4
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[26]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[26]),
        .I4(mem_reg_r1_0_15_24_29_i_16[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[26]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_24_29_i_5
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[29]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[29]),
        .I4(mem_reg_r1_0_15_24_29_i_23[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[29]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_24_29_i_6
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[28]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[28]),
        .I4(mem_reg_r1_0_15_24_29_i_23[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[28]));
  CARRY4 mem_reg_r1_0_15_24_29_i_7
       (.CI(mem_reg_r1_0_15_18_23_i_7_n_0),
        .CO({mem_reg_r1_0_15_24_29_i_7_n_0,NLW_mem_reg_r1_0_15_24_29_i_7_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(cpu_bufg[26:23]),
        .O(mem_reg_r1_0_15_24_29_i_16),
        .S(\q_reg[27]_0 ));
  CARRY4 mem_reg_r1_0_15_24_29_i_8
       (.CI(mem_reg_r1_0_15_24_29_i_7_n_0),
        .CO(NLW_mem_reg_r1_0_15_24_29_i_8_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,cpu_bufg[29:27]}),
        .O(mem_reg_r1_0_15_24_29_i_23),
        .S(S));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_24_29_i_9
       (.I0(rd10[27]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[27]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[26]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_30_31__0_i_1
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[31]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[31]),
        .I4(mem_reg_r1_0_15_24_29_i_23[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[31]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_30_31_i_1
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[30]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[30]),
        .I4(mem_reg_r1_0_15_24_29_i_23[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[30]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_6_11_i_1
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[7]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[7]),
        .I4(mem_reg_r1_0_15_0_5_i_39[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[7]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_6_11_i_10
       (.I0(rd10[9]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[9]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[8]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_6_11_i_11
       (.I0(rd10[8]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[8]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[7]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_6_11_i_2
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[6]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[6]),
        .I4(mem_reg_r1_0_15_0_5_i_39[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[6]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_6_11_i_3
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[9]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[9]),
        .I4(mem_reg_r1_0_15_6_11_i_15[1]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[9]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_6_11_i_4
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[8]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[8]),
        .I4(mem_reg_r1_0_15_6_11_i_15[0]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[8]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_6_11_i_5
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[11]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[11]),
        .I4(mem_reg_r1_0_15_6_11_i_15[3]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[11]));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    mem_reg_r1_0_15_6_11_i_6
       (.I0(mem_reg_r1_0_15_0_5_i_16_n_0),
        .I1(rd[10]),
        .I2(\q_reg[4]_1 ),
        .I3(rd10[10]),
        .I4(mem_reg_r1_0_15_6_11_i_15[2]),
        .I5(mem_reg_r1_0_15_0_5_i_19_n_0),
        .O(wd3[10]));
  CARRY4 mem_reg_r1_0_15_6_11_i_7
       (.CI(mem_reg_r1_0_15_0_5_i_22_n_0),
        .CO({mem_reg_r1_0_15_6_11_i_7_n_0,NLW_mem_reg_r1_0_15_6_11_i_7_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(cpu_bufg[10:7]),
        .O(mem_reg_r1_0_15_6_11_i_15),
        .S(\q_reg[11]_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_6_11_i_8
       (.I0(rd10[11]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[11]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[10]));
  LUT4 #(
    .INIT(16'hF888)) 
    mem_reg_r1_0_15_6_11_i_9
       (.I0(rd10[10]),
        .I1(\q_reg[6]_2 ),
        .I2(plusOp[10]),
        .I3(ADDRA[3]),
        .O(cpu_bufg[9]));
  LUT6 #(
    .INIT(64'h0000001000003041)) 
    mem_reg_r2_0_15_0_5_i_1
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[0]),
        .I4(q[7]),
        .I5(q[3]),
        .O(ADDRC[3]));
  LUT6 #(
    .INIT(64'h0144010404014001)) 
    mem_reg_r2_0_15_0_5_i_2
       (.I0(q[7]),
        .I1(q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(Q[0]),
        .I5(Q[3]),
        .O(ADDRC[2]));
  LUT6 #(
    .INIT(64'h00100033000F0079)) 
    mem_reg_r2_0_15_0_5_i_3
       (.I0(Q[0]),
        .I1(Q[3]),
        .I2(q[3]),
        .I3(q[7]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(ADDRC[1]));
  LUT6 #(
    .INIT(64'h0000410300008101)) 
    mem_reg_r2_0_15_0_5_i_4
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(q[3]),
        .I4(q[7]),
        .I5(Q[3]),
        .O(ADDRC[0]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[0]_i_1 
       (.I0(q[0]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_0_5_i_18_n_7),
        .O(\q[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[10]_i_1 
       (.I0(PC_int[10]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_6_11_i_15[2]),
        .O(\q[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[11]_i_1 
       (.I0(PC_int[11]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_6_11_i_15[3]),
        .O(\q[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[12]_i_1 
       (.I0(PC_int[12]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_16[0]),
        .O(\q[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[13]_i_1 
       (.I0(PC_int[13]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_16[1]),
        .O(\q[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[14]_i_1 
       (.I0(PC_int[14]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_16[2]),
        .O(\q[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[15]_i_1 
       (.I0(PC_int[15]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_16[3]),
        .O(\q[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[16]_i_1 
       (.I0(PC_int[16]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_24[0]),
        .O(\q[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[17]_i_1 
       (.I0(PC_int[17]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_24[1]),
        .O(\q[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[18]_i_1 
       (.I0(PC_int[18]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_24[2]),
        .O(\q[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[19]_i_1 
       (.I0(PC_int[19]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_12_17_i_24[3]),
        .O(\q[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[1]_i_1 
       (.I0(PC_int[1]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_0_5_i_18_n_6),
        .O(\q[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[20]_i_1 
       (.I0(PC_int[20]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_18_23_i_15[0]),
        .O(\q[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[21]_i_1 
       (.I0(PC_int[21]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_18_23_i_15[1]),
        .O(\q[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[22]_i_1 
       (.I0(PC_int[22]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_18_23_i_15[2]),
        .O(\q[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[23]_i_1 
       (.I0(PC_int[23]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_18_23_i_15[3]),
        .O(\q[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[24]_i_1 
       (.I0(PC_int[24]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_16[0]),
        .O(\q[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[25]_i_1 
       (.I0(PC_int[25]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_16[1]),
        .O(\q[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[26]_i_1 
       (.I0(PC_int[26]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_16[2]),
        .O(\q[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[27]_i_1 
       (.I0(PC_int[27]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_16[3]),
        .O(\q[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[28]_i_1 
       (.I0(PC_int[28]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_23[0]),
        .O(\q[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[29]_i_1 
       (.I0(PC_int[29]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_23[1]),
        .O(\q[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[2]_i_1 
       (.I0(PC_int[2]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(O[0]),
        .O(\q[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[30]_i_1 
       (.I0(PC_int[30]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_23[2]),
        .O(\q[30]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[31]_i_1 
       (.I0(PC_int[31]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_24_29_i_23[3]),
        .O(\q[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFBFFFFFBFFFBF)) 
    \q[31]_i_3 
       (.I0(\LEDS_OBUF[7]_inst_i_7_n_0 ),
        .I1(Q[0]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(p_2_in),
        .O(\q[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[3]_i_1 
       (.I0(PC_int[3]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(O[1]),
        .O(\q[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[4]_i_1 
       (.I0(PC_int[4]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_0_5_i_39[0]),
        .O(\q[4]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \q[4]_i_3 
       (.I0(Q[0]),
        .O(\q[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[5]_i_1 
       (.I0(PC_int[5]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_0_5_i_39[1]),
        .O(\q[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[6]_i_1 
       (.I0(PC_int[6]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_0_5_i_39[2]),
        .O(\q[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[7]_i_1 
       (.I0(PC_int[7]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_0_5_i_39[3]),
        .O(\q[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[8]_i_1 
       (.I0(PC_int[8]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_6_11_i_15[0]),
        .O(\q[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \q[9]_i_1 
       (.I0(PC_int[9]),
        .I1(\q[31]_i_3_n_0 ),
        .I2(mem_reg_r1_0_15_6_11_i_15[1]),
        .O(\q[9]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[0] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[0]_i_1_n_0 ),
        .Q(q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[10] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[10]_i_1_n_0 ),
        .Q(q[10]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[11] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[11]_i_1_n_0 ),
        .Q(q[11]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[12] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[12]_i_1_n_0 ),
        .Q(q[12]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[12]_i_2 
       (.CI(\q_reg[8]_i_2_n_0 ),
        .CO({\q_reg[12]_i_2_n_0 ,\NLW_q_reg[12]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC_int[12:9]),
        .S(q[12:9]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[13] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[13]_i_1_n_0 ),
        .Q(q[13]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[14] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[14]_i_1_n_0 ),
        .Q(q[14]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[15] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[15]_i_1_n_0 ),
        .Q(q[15]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[16] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[16]_i_1_n_0 ),
        .Q(q[16]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[16]_i_2 
       (.CI(\q_reg[12]_i_2_n_0 ),
        .CO({\q_reg[16]_i_2_n_0 ,\NLW_q_reg[16]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC_int[16:13]),
        .S(q[16:13]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[17] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[17]_i_1_n_0 ),
        .Q(q[17]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[18] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[18]_i_1_n_0 ),
        .Q(q[18]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[19] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[19]_i_1_n_0 ),
        .Q(q[19]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[1] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[1]_i_1_n_0 ),
        .Q(q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[20] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[20]_i_1_n_0 ),
        .Q(q[20]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[20]_i_2 
       (.CI(\q_reg[16]_i_2_n_0 ),
        .CO({\q_reg[20]_i_2_n_0 ,\NLW_q_reg[20]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC_int[20:17]),
        .S(q[20:17]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[21] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[21]_i_1_n_0 ),
        .Q(q[21]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[22] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[22]_i_1_n_0 ),
        .Q(q[22]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[23] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[23]_i_1_n_0 ),
        .Q(q[23]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[24] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[24]_i_1_n_0 ),
        .Q(q[24]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[24]_i_2 
       (.CI(\q_reg[20]_i_2_n_0 ),
        .CO({\q_reg[24]_i_2_n_0 ,\NLW_q_reg[24]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC_int[24:21]),
        .S(q[24:21]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[25] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[25]_i_1_n_0 ),
        .Q(q[25]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[26] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[26]_i_1_n_0 ),
        .Q(q[26]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[27] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[27]_i_1_n_0 ),
        .Q(q[27]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[28] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[28]_i_1_n_0 ),
        .Q(q[28]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[28]_i_2 
       (.CI(\q_reg[24]_i_2_n_0 ),
        .CO({\q_reg[28]_i_2_n_0 ,\NLW_q_reg[28]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC_int[28:25]),
        .S(q[28:25]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[29] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[29]_i_1_n_0 ),
        .Q(q[29]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[2] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[2]_i_1_n_0 ),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[30] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[30]_i_1_n_0 ),
        .Q(q[30]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[31] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[31]_i_1_n_0 ),
        .Q(q[31]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[31]_i_2 
       (.CI(\q_reg[28]_i_2_n_0 ),
        .CO(\NLW_q_reg[31]_i_2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_q_reg[31]_i_2_O_UNCONNECTED [3],PC_int[31:29]}),
        .S({1'b0,q[31:29]}));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[3] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[3]_i_1_n_0 ),
        .Q(q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[4] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[4]_i_1_n_0 ),
        .Q(Q[1]));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \q_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\q_reg[4]_i_2_n_0 ,\NLW_q_reg[4]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,Q[0],1'b0}),
        .O(PC_int[4:1]),
        .S({Q[1],q[3],\q[4]_i_3_n_0 ,q[1]}));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[5] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[5]_i_1_n_0 ),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[6] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[6]_i_1_n_0 ),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[7] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[7]_i_1_n_0 ),
        .Q(q[7]));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[8] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[8]_i_1_n_0 ),
        .Q(q[8]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \q_reg[8]_i_2 
       (.CI(\q_reg[4]_i_2_n_0 ),
        .CO({\q_reg[8]_i_2_n_0 ,\NLW_q_reg[8]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(PC_int[8:5]),
        .S({q[8:7],Q[3:2]}));
  FDCE #(
    .INIT(1'b0)) 
    \q_reg[9] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(\q_reg[0]_0 ),
        .D(\q[9]_i_1_n_0 ),
        .Q(q[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[0]_i_1 
       (.I0(q[0]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[0]),
        .O(wd[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[1]_i_1 
       (.I0(q[1]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[1]),
        .O(wd[1]));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[2]_i_1 
       (.I0(plusOp[2]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[2]),
        .O(wd[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[3]_i_1 
       (.I0(plusOp[3]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[3]),
        .O(wd[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[4]_i_1 
       (.I0(plusOp[4]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[4]),
        .O(wd[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[5]_i_1 
       (.I0(plusOp[5]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[5]),
        .O(wd[5]));
  LUT1 #(
    .INIT(2'h1)) 
    \success_data[5]_i_3 
       (.I0(q[3]),
        .O(\success_data[5]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[6]_i_1 
       (.I0(\q_reg[31]_0 [0]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[6]),
        .O(wd[6]));
  LUT4 #(
    .INIT(16'h0200)) 
    \success_data[7]_i_1 
       (.I0(success_reg_reg),
        .I1(mem_reg_r1_0_15_0_5_i_18_n_7),
        .I2(mem_reg_r1_0_15_0_5_i_18_n_6),
        .I3(data7),
        .O(E));
  LUT3 #(
    .INIT(8'hB8)) 
    \success_data[7]_i_2 
       (.I0(plusOp[7]),
        .I1(\success_data[7]_i_5_n_0 ),
        .I2(rd20[7]),
        .O(wd[7]));
  LUT6 #(
    .INIT(64'h0000001000000001)) 
    \success_data[7]_i_5 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[0]),
        .I4(q[7]),
        .I5(q[3]),
        .O(\success_data[7]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 \success_data_reg[5]_i_2 
       (.CI(1'b0),
        .CO({\success_data_reg[5]_i_2_n_0 ,\NLW_success_data_reg[5]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,q[3],1'b0}),
        .O(plusOp[5:2]),
        .S({Q[2:1],\success_data[5]_i_3_n_0 ,Q[0]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \success_data_reg[7]_i_4 
       (.CI(\success_data_reg[5]_i_2_n_0 ),
        .CO({\success_data_reg[7]_i_4_n_0 ,\NLW_success_data_reg[7]_i_4_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({plusOp[9:7],\q_reg[31]_0 [0]}),
        .S({q[9:7],Q[3]}));
  LUT4 #(
    .INIT(16'h0200)) 
    \sum_data[7]_i_1 
       (.I0(\sum_data_reg[0] ),
        .I1(mem_reg_r1_0_15_0_5_i_18_n_7),
        .I2(mem_reg_r1_0_15_0_5_i_18_n_6),
        .I3(data7),
        .O(\q_reg[3]_1 ));
endmodule

module pc_logic
   (p_2_in,
    mem_reg_r1_0_15_12_17_i_8,
    mem_reg_r1_0_15_0_5_i_22,
    mem_reg_r1_0_15_12_17_i_7,
    mem_reg_r1_0_15_24_29_i_7,
    mem_reg_r1_0_15_24_29_i_8,
    \Flags_reg[2]_0 ,
    cpu_clk,
    Q,
    O,
    \Flags[2]_i_2 ,
    \Flags[2]_i_2_0 ,
    \Flags[2]_i_2_1 ,
    \Flags[2]_i_2_2 ,
    \Flags_reg[2]_1 ,
    \Flags_reg[2]_2 ,
    \Flags_reg[2]_3 );
  output p_2_in;
  output mem_reg_r1_0_15_12_17_i_8;
  output mem_reg_r1_0_15_0_5_i_22;
  output mem_reg_r1_0_15_12_17_i_7;
  output mem_reg_r1_0_15_24_29_i_7;
  output mem_reg_r1_0_15_24_29_i_8;
  input \Flags_reg[2]_0 ;
  input cpu_clk;
  input [0:0]Q;
  input [3:0]O;
  input [3:0]\Flags[2]_i_2 ;
  input [3:0]\Flags[2]_i_2_0 ;
  input [1:0]\Flags[2]_i_2_1 ;
  input [3:0]\Flags[2]_i_2_2 ;
  input [3:0]\Flags_reg[2]_1 ;
  input [3:0]\Flags_reg[2]_2 ;
  input [3:0]\Flags_reg[2]_3 ;

  wire [3:0]\Flags[2]_i_2 ;
  wire [3:0]\Flags[2]_i_2_0 ;
  wire [1:0]\Flags[2]_i_2_1 ;
  wire [3:0]\Flags[2]_i_2_2 ;
  wire \Flags_reg[2]_0 ;
  wire [3:0]\Flags_reg[2]_1 ;
  wire [3:0]\Flags_reg[2]_2 ;
  wire [3:0]\Flags_reg[2]_3 ;
  wire [3:0]O;
  wire [0:0]Q;
  wire cpu_clk;
  wire mem_reg_r1_0_15_0_5_i_22;
  wire mem_reg_r1_0_15_12_17_i_7;
  wire mem_reg_r1_0_15_12_17_i_8;
  wire mem_reg_r1_0_15_24_29_i_7;
  wire mem_reg_r1_0_15_24_29_i_8;
  wire p_2_in;

  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \Flags[2]_i_3 
       (.I0(\Flags_reg[2]_3 [0]),
        .I1(\Flags_reg[2]_3 [1]),
        .I2(\Flags_reg[2]_2 [2]),
        .I3(\Flags_reg[2]_2 [3]),
        .I4(\Flags_reg[2]_3 [3]),
        .I5(\Flags_reg[2]_3 [2]),
        .O(mem_reg_r1_0_15_24_29_i_8));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \Flags[2]_i_4 
       (.I0(\Flags_reg[2]_1 [2]),
        .I1(\Flags_reg[2]_1 [3]),
        .I2(\Flags_reg[2]_1 [0]),
        .I3(\Flags_reg[2]_1 [1]),
        .I4(\Flags_reg[2]_2 [1]),
        .I5(\Flags_reg[2]_2 [0]),
        .O(mem_reg_r1_0_15_24_29_i_7));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \Flags[2]_i_7 
       (.I0(O[0]),
        .I1(O[1]),
        .I2(\Flags[2]_i_2 [2]),
        .I3(\Flags[2]_i_2 [3]),
        .I4(O[3]),
        .I5(O[2]),
        .O(mem_reg_r1_0_15_12_17_i_8));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \Flags[2]_i_8 
       (.I0(\Flags[2]_i_2_2 [2]),
        .I1(\Flags[2]_i_2_2 [3]),
        .I2(\Flags[2]_i_2_2 [0]),
        .I3(\Flags[2]_i_2_2 [1]),
        .I4(\Flags[2]_i_2 [1]),
        .I5(\Flags[2]_i_2 [0]),
        .O(mem_reg_r1_0_15_12_17_i_7));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \Flags[2]_i_9 
       (.I0(\Flags[2]_i_2_0 [0]),
        .I1(\Flags[2]_i_2_0 [1]),
        .I2(\Flags[2]_i_2_1 [0]),
        .I3(\Flags[2]_i_2_1 [1]),
        .I4(\Flags[2]_i_2_0 [3]),
        .I5(\Flags[2]_i_2_0 [2]),
        .O(mem_reg_r1_0_15_0_5_i_22));
  FDCE #(
    .INIT(1'b0)) 
    \Flags_reg[2] 
       (.C(cpu_clk),
        .CE(1'b1),
        .CLR(Q),
        .D(\Flags_reg[2]_0 ),
        .Q(p_2_in));
endmodule

module regfile
   (rd10,
    rd20,
    \q_reg[2] ,
    cpu_clk,
    p_0_in__0,
    wd3,
    ADDRA,
    Instr,
    ADDRC,
    Q,
    \Flags_reg[2] );
  output [31:0]rd10;
  output [31:0]rd20;
  output \q_reg[2] ;
  input cpu_clk;
  input p_0_in__0;
  input [31:0]wd3;
  input [3:0]ADDRA;
  input [3:0]Instr;
  input [3:0]ADDRC;
  input [0:0]Q;
  input \Flags_reg[2] ;

  wire [3:0]ADDRA;
  wire [3:0]ADDRC;
  wire \Flags_reg[2] ;
  wire [3:0]Instr;
  wire [0:0]Q;
  wire cpu_clk;
  wire p_0_in__0;
  wire \q_reg[2] ;
  wire [31:0]rd10;
  wire [31:0]rd20;
  wire [31:0]wd3;
  wire [1:0]NLW_mem_reg_r1_0_15_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r1_0_15_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r1_0_15_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r1_0_15_24_29_DOD_UNCONNECTED;
  wire NLW_mem_reg_r1_0_15_30_31_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_15_30_31__0_SPO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r1_0_15_6_11_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r2_0_15_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r2_0_15_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r2_0_15_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r2_0_15_24_29_DOD_UNCONNECTED;
  wire NLW_mem_reg_r2_0_15_30_31_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_15_30_31__0_SPO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_r2_0_15_6_11_DOD_UNCONNECTED;

  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \Flags[2]_i_5 
       (.I0(rd10[3]),
        .I1(Q),
        .I2(rd10[2]),
        .I3(rd10[1]),
        .I4(rd10[0]),
        .I5(\Flags_reg[2] ),
        .O(\q_reg[2] ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_0_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_UNIQ_BASE_ mem_reg_r1_0_15_0_5
       (.ADDRA({1'b0,ADDRA}),
        .ADDRB({1'b0,ADDRA}),
        .ADDRC({1'b0,ADDRA}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[1:0]),
        .DIB(wd3[3:2]),
        .DIC(wd3[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[1:0]),
        .DOB(rd10[3:2]),
        .DOC(rd10[5:4]),
        .DOD(NLW_mem_reg_r1_0_15_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_12_17" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD1 mem_reg_r1_0_15_12_17
       (.ADDRA({1'b0,ADDRA}),
        .ADDRB({1'b0,ADDRA}),
        .ADDRC({1'b0,ADDRA}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[13:12]),
        .DIB(wd3[15:14]),
        .DIC(wd3[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[13:12]),
        .DOB(rd10[15:14]),
        .DOC(rd10[17:16]),
        .DOD(NLW_mem_reg_r1_0_15_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_18_23" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD2 mem_reg_r1_0_15_18_23
       (.ADDRA({1'b0,ADDRA}),
        .ADDRB({1'b0,ADDRA}),
        .ADDRC({1'b0,ADDRA}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[19:18]),
        .DIB(wd3[21:20]),
        .DIC(wd3[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[19:18]),
        .DOB(rd10[21:20]),
        .DOC(rd10[23:22]),
        .DOD(NLW_mem_reg_r1_0_15_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_24_29" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD3 mem_reg_r1_0_15_24_29
       (.ADDRA({1'b0,ADDRA}),
        .ADDRB({1'b0,ADDRA}),
        .ADDRC({1'b0,ADDRA}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[25:24]),
        .DIB(wd3[27:26]),
        .DIC(wd3[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[25:24]),
        .DOB(rd10[27:26]),
        .DOC(rd10[29:28]),
        .DOD(NLW_mem_reg_r1_0_15_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT = "32'h00000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D_UNIQ_BASE_ mem_reg_r1_0_15_30_31
       (.A0(Instr[0]),
        .A1(Instr[1]),
        .A2(Instr[2]),
        .A3(Instr[3]),
        .A4(1'b0),
        .D(wd3[30]),
        .DPO(rd10[30]),
        .DPRA0(ADDRA[0]),
        .DPRA1(ADDRA[1]),
        .DPRA2(ADDRA[2]),
        .DPRA3(ADDRA[3]),
        .DPRA4(1'b0),
        .SPO(NLW_mem_reg_r1_0_15_30_31_SPO_UNCONNECTED),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT = "32'h00000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D_HD4 mem_reg_r1_0_15_30_31__0
       (.A0(Instr[0]),
        .A1(Instr[1]),
        .A2(Instr[2]),
        .A3(Instr[3]),
        .A4(1'b0),
        .D(wd3[31]),
        .DPO(rd10[31]),
        .DPRA0(ADDRA[0]),
        .DPRA1(ADDRA[1]),
        .DPRA2(ADDRA[2]),
        .DPRA3(ADDRA[3]),
        .DPRA4(1'b0),
        .SPO(NLW_mem_reg_r1_0_15_30_31__0_SPO_UNCONNECTED),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r1_0_15_6_11" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD5 mem_reg_r1_0_15_6_11
       (.ADDRA({1'b0,ADDRA}),
        .ADDRB({1'b0,ADDRA}),
        .ADDRC({1'b0,ADDRA}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[7:6]),
        .DIB(wd3[9:8]),
        .DIC(wd3[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(rd10[7:6]),
        .DOB(rd10[9:8]),
        .DOC(rd10[11:10]),
        .DOD(NLW_mem_reg_r1_0_15_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_0_5" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_HD6 mem_reg_r2_0_15_0_5
       (.ADDRA({1'b0,ADDRC}),
        .ADDRB({1'b0,ADDRC}),
        .ADDRC({1'b0,ADDRC}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[1:0]),
        .DIB(wd3[3:2]),
        .DIC(wd3[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[1:0]),
        .DOB(rd20[3:2]),
        .DOC(rd20[5:4]),
        .DOD(NLW_mem_reg_r2_0_15_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_12_17" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD7 mem_reg_r2_0_15_12_17
       (.ADDRA({1'b0,ADDRC}),
        .ADDRB({1'b0,ADDRC}),
        .ADDRC({1'b0,ADDRC}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[13:12]),
        .DIB(wd3[15:14]),
        .DIC(wd3[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[13:12]),
        .DOB(rd20[15:14]),
        .DOC(rd20[17:16]),
        .DOD(NLW_mem_reg_r2_0_15_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_18_23" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD8 mem_reg_r2_0_15_18_23
       (.ADDRA({1'b0,ADDRC}),
        .ADDRB({1'b0,ADDRC}),
        .ADDRC({1'b0,ADDRC}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[19:18]),
        .DIB(wd3[21:20]),
        .DIC(wd3[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[19:18]),
        .DOB(rd20[21:20]),
        .DOC(rd20[23:22]),
        .DOD(NLW_mem_reg_r2_0_15_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_24_29" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD9 mem_reg_r2_0_15_24_29
       (.ADDRA({1'b0,ADDRC}),
        .ADDRB({1'b0,ADDRC}),
        .ADDRC({1'b0,ADDRC}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[25:24]),
        .DIB(wd3[27:26]),
        .DIC(wd3[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[25:24]),
        .DOB(rd20[27:26]),
        .DOC(rd20[29:28]),
        .DOD(NLW_mem_reg_r2_0_15_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT = "32'h00000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D_HD10 mem_reg_r2_0_15_30_31
       (.A0(Instr[0]),
        .A1(Instr[1]),
        .A2(Instr[2]),
        .A3(Instr[3]),
        .A4(1'b0),
        .D(wd3[30]),
        .DPO(rd20[30]),
        .DPRA0(ADDRC[0]),
        .DPRA1(ADDRC[1]),
        .DPRA2(ADDRC[2]),
        .DPRA3(ADDRC[3]),
        .DPRA4(1'b0),
        .SPO(NLW_mem_reg_r2_0_15_30_31_SPO_UNCONNECTED),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT = "32'h00000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_30_31" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32X1D_HD11 mem_reg_r2_0_15_30_31__0
       (.A0(Instr[0]),
        .A1(Instr[1]),
        .A2(Instr[2]),
        .A3(Instr[3]),
        .A4(1'b0),
        .D(wd3[31]),
        .DPO(rd20[31]),
        .DPRA0(ADDRC[0]),
        .DPRA1(ADDRC[1]),
        .DPRA2(ADDRC[2]),
        .DPRA3(ADDRC[3]),
        .DPRA4(1'b0),
        .SPO(NLW_mem_reg_r2_0_15_30_31__0_SPO_UNCONNECTED),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "480" *) 
  (* RTL_RAM_NAME = "u_top/arm_inst/dp/rf/mem_reg_r2_0_15_6_11" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "14" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD12 mem_reg_r2_0_15_6_11
       (.ADDRA({1'b0,ADDRC}),
        .ADDRB({1'b0,ADDRC}),
        .ADDRC({1'b0,ADDRC}),
        .ADDRD({1'b0,Instr}),
        .DIA(wd3[7:6]),
        .DIB(wd3[9:8]),
        .DIC(wd3[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(rd20[7:6]),
        .DOB(rd20[9:8]),
        .DOC(rd20[11:10]),
        .DOD(NLW_mem_reg_r2_0_15_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(cpu_clk),
        .WE(p_0_in__0));
endmodule

module top
   (\q_reg[9] ,
    O,
    mem_reg_r1_0_15_0_5_i_39,
    LEDS_OBUF,
    E,
    MemWrite,
    \q_reg[3] ,
    cpu_clk,
    Q,
    \LEDS_OBUF[6]_inst_i_1 ,
    SW_IBUF,
    \LEDS[4] ,
    \LEDS[7] ,
    \LEDS[3] ,
    \LEDS[5] ,
    \LEDS_OBUF[7]_inst_i_1 ,
    \LEDS[5]_0 ,
    \LEDS_OBUF[2]_inst_i_3 ,
    \LEDS[6] ,
    success_reg_reg,
    \sum_data_reg[0] ,
    \LEDS[7]_0 );
  output [7:0]\q_reg[9] ;
  output [1:0]O;
  output [3:0]mem_reg_r1_0_15_0_5_i_39;
  output [7:0]LEDS_OBUF;
  output [0:0]E;
  output MemWrite;
  output [0:0]\q_reg[3] ;
  input cpu_clk;
  input [0:0]Q;
  input [6:0]\LEDS_OBUF[6]_inst_i_1 ;
  input [2:0]SW_IBUF;
  input \LEDS[4] ;
  input \LEDS[7] ;
  input \LEDS[3] ;
  input \LEDS[5] ;
  input [7:0]\LEDS_OBUF[7]_inst_i_1 ;
  input \LEDS[5]_0 ;
  input \LEDS_OBUF[2]_inst_i_3 ;
  input \LEDS[6] ;
  input success_reg_reg;
  input \sum_data_reg[0] ;
  input \LEDS[7]_0 ;

  wire [0:0]E;
  wire \LEDS[3] ;
  wire \LEDS[4] ;
  wire \LEDS[5] ;
  wire \LEDS[5]_0 ;
  wire \LEDS[6] ;
  wire \LEDS[7] ;
  wire \LEDS[7]_0 ;
  wire [7:0]LEDS_OBUF;
  wire \LEDS_OBUF[2]_inst_i_3 ;
  wire [6:0]\LEDS_OBUF[6]_inst_i_1 ;
  wire [7:0]\LEDS_OBUF[7]_inst_i_1 ;
  wire MemWrite;
  wire [1:0]O;
  wire [0:0]Q;
  wire [2:0]SW_IBUF;
  wire cpu_clk;
  wire [3:0]mem_reg_r1_0_15_0_5_i_39;
  wire [5:0]p_0_in;
  wire [0:0]\q_reg[3] ;
  wire [7:0]\q_reg[9] ;
  wire [31:0]rd;
  wire success_reg_reg;
  wire \sum_data_reg[0] ;
  wire [31:8]wd;

  arm arm_inst
       (.E(E),
        .\LEDS[3] (\LEDS[3] ),
        .\LEDS[4] (\LEDS[4] ),
        .\LEDS[5] (\LEDS[5] ),
        .\LEDS[5]_0 (\LEDS[5]_0 ),
        .\LEDS[6] (\LEDS[6] ),
        .\LEDS[7] (\LEDS[7] ),
        .\LEDS[7]_0 (\LEDS[7]_0 ),
        .LEDS_OBUF(LEDS_OBUF),
        .\LEDS_OBUF[2]_inst_i_3 (\LEDS_OBUF[2]_inst_i_3 ),
        .\LEDS_OBUF[6]_inst_i_1 (\LEDS_OBUF[6]_inst_i_1 ),
        .\LEDS_OBUF[7]_inst_i_1 (\LEDS_OBUF[7]_inst_i_1 ),
        .O(O),
        .Q(Q),
        .SW_IBUF(SW_IBUF),
        .cpu_clk(cpu_clk),
        .data7(MemWrite),
        .mem_reg_r1_0_15_0_5_i_39(mem_reg_r1_0_15_0_5_i_39),
        .p_0_in(p_0_in),
        .\q_reg[3] (\q_reg[3] ),
        .rd(rd),
        .success_reg_reg(success_reg_reg),
        .\sum_data_reg[0] (\sum_data_reg[0] ),
        .wd({wd,\q_reg[9] }));
  dmem dmem_inst
       (.cpu_clk(cpu_clk),
        .data7(MemWrite),
        .p_0_in(p_0_in),
        .rd(rd),
        .wd({wd,\q_reg[9] }));
endmodule

(* ECO_CHECKSUM = "ce7a38e2" *) 
(* NotValidForBitStream *)
module top_zedboard
   (CLK_100M,
    RST_BTN,
    SW,
    LEDS);
  input CLK_100M;
  input RST_BTN;
  input [7:0]SW;
  output [7:0]LEDS;

  wire CLK_100M;
  wire CLK_100M_IBUF;
  wire CLK_100M_IBUF_BUFG;
  wire [7:0]LEDS;
  wire [7:0]LEDS_OBUF;
  wire \LEDS_OBUF[2]_inst_i_8_n_0 ;
  wire \LEDS_OBUF[3]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[4]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[5]_inst_i_3_n_0 ;
  wire \LEDS_OBUF[5]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[6]_inst_i_4_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_2_n_0 ;
  wire \LEDS_OBUF[7]_inst_i_5_n_0 ;
  wire MemWrite;
  wire RST_BTN;
  wire RST_BTN_IBUF;
  wire [7:0]SW;
  wire [2:0]SW_IBUF;
  wire cpu_clk;
  wire [7:0]data0;
  wire reset_cpu;
  wire \rst_sync_reg_n_0_[0] ;
  wire \success_data[7]_i_3_n_0 ;
  wire \success_data_reg_n_0_[7] ;
  wire \sum_data[7]_i_2_n_0 ;
  wire \sum_data_reg_n_0_[0] ;
  wire \sum_data_reg_n_0_[1] ;
  wire \sum_data_reg_n_0_[2] ;
  wire \sum_data_reg_n_0_[3] ;
  wire \sum_data_reg_n_0_[4] ;
  wire \sum_data_reg_n_0_[5] ;
  wire \sum_data_reg_n_0_[6] ;
  wire \sum_data_reg_n_0_[7] ;
  wire u_top_n_10;
  wire u_top_n_11;
  wire u_top_n_12;
  wire u_top_n_13;
  wire u_top_n_22;
  wire u_top_n_24;
  wire u_top_n_8;
  wire u_top_n_9;
  wire [7:0]wd;

initial begin
 $sdf_annotate("arm_tb_time_impl.sdf",,,,"tool_control");
end
  BUFG CLK_100M_IBUF_BUFG_inst
       (.I(CLK_100M_IBUF),
        .O(CLK_100M_IBUF_BUFG));
  IBUF #(
    .CCIO_EN("TRUE")) 
    CLK_100M_IBUF_inst
       (.I(CLK_100M),
        .O(CLK_100M_IBUF));
  OBUF \LEDS_OBUF[0]_inst 
       (.I(LEDS_OBUF[0]),
        .O(LEDS[0]));
  OBUF \LEDS_OBUF[1]_inst 
       (.I(LEDS_OBUF[1]),
        .O(LEDS[1]));
  OBUF \LEDS_OBUF[2]_inst 
       (.I(LEDS_OBUF[2]),
        .O(LEDS[2]));
  LUT2 #(
    .INIT(4'h2)) 
    \LEDS_OBUF[2]_inst_i_8 
       (.I0(SW_IBUF[0]),
        .I1(SW_IBUF[2]),
        .O(\LEDS_OBUF[2]_inst_i_8_n_0 ));
  OBUF \LEDS_OBUF[3]_inst 
       (.I(LEDS_OBUF[3]),
        .O(LEDS[3]));
  LUT3 #(
    .INIT(8'h04)) 
    \LEDS_OBUF[3]_inst_i_2 
       (.I0(SW_IBUF[2]),
        .I1(SW_IBUF[1]),
        .I2(SW_IBUF[0]),
        .O(\LEDS_OBUF[3]_inst_i_2_n_0 ));
  OBUF \LEDS_OBUF[4]_inst 
       (.I(LEDS_OBUF[4]),
        .O(LEDS[4]));
  LUT2 #(
    .INIT(4'h2)) 
    \LEDS_OBUF[4]_inst_i_4 
       (.I0(SW_IBUF[1]),
        .I1(SW_IBUF[2]),
        .O(\LEDS_OBUF[4]_inst_i_4_n_0 ));
  OBUF \LEDS_OBUF[5]_inst 
       (.I(LEDS_OBUF[5]),
        .O(LEDS[5]));
  LUT2 #(
    .INIT(4'h1)) 
    \LEDS_OBUF[5]_inst_i_3 
       (.I0(SW_IBUF[0]),
        .I1(SW_IBUF[1]),
        .O(\LEDS_OBUF[5]_inst_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \LEDS_OBUF[5]_inst_i_4 
       (.I0(SW_IBUF[1]),
        .I1(SW_IBUF[0]),
        .I2(SW_IBUF[2]),
        .O(\LEDS_OBUF[5]_inst_i_4_n_0 ));
  OBUF \LEDS_OBUF[6]_inst 
       (.I(LEDS_OBUF[6]),
        .O(LEDS[6]));
  LUT3 #(
    .INIT(8'h40)) 
    \LEDS_OBUF[6]_inst_i_4 
       (.I0(SW_IBUF[0]),
        .I1(SW_IBUF[1]),
        .I2(SW_IBUF[2]),
        .O(\LEDS_OBUF[6]_inst_i_4_n_0 ));
  OBUF \LEDS_OBUF[7]_inst 
       (.I(LEDS_OBUF[7]),
        .O(LEDS[7]));
  LUT5 #(
    .INIT(32'h83028002)) 
    \LEDS_OBUF[7]_inst_i_2 
       (.I0(data0[7]),
        .I1(SW_IBUF[0]),
        .I2(SW_IBUF[1]),
        .I3(SW_IBUF[2]),
        .I4(\success_data_reg_n_0_[7] ),
        .O(\LEDS_OBUF[7]_inst_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \LEDS_OBUF[7]_inst_i_5 
       (.I0(SW_IBUF[2]),
        .I1(SW_IBUF[1]),
        .I2(SW_IBUF[0]),
        .O(\LEDS_OBUF[7]_inst_i_5_n_0 ));
  IBUF #(
    .CCIO_EN("TRUE")) 
    RST_BTN_IBUF_inst
       (.I(RST_BTN),
        .O(RST_BTN_IBUF));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \SW_IBUF[0]_inst 
       (.I(SW[0]),
        .O(SW_IBUF[0]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \SW_IBUF[1]_inst 
       (.I(SW[1]),
        .O(SW_IBUF[1]));
  IBUF #(
    .CCIO_EN("TRUE")) 
    \SW_IBUF[2]_inst 
       (.I(SW[2]),
        .O(SW_IBUF[2]));
  (* box_type = "PRIMITIVE" *) 
  BUFG cpu_bufg
       (.I(CLK_100M_IBUF),
        .O(cpu_clk));
  FDRE #(
    .INIT(1'b1)) 
    \rst_sync_reg[0] 
       (.C(CLK_100M_IBUF_BUFG),
        .CE(1'b1),
        .D(RST_BTN_IBUF),
        .Q(\rst_sync_reg_n_0_[0] ),
        .R(1'b0));
  (* \PinAttr:D:HOLD_DETOUR  = "191" *) 
  FDRE #(
    .INIT(1'b1)) 
    \rst_sync_reg[1] 
       (.C(CLK_100M_IBUF_BUFG),
        .CE(1'b1),
        .D(\rst_sync_reg_n_0_[0] ),
        .Q(reset_cpu),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \success_data[7]_i_3 
       (.I0(u_top_n_13),
        .I1(u_top_n_12),
        .I2(u_top_n_8),
        .I3(u_top_n_9),
        .I4(u_top_n_10),
        .I5(u_top_n_11),
        .O(\success_data[7]_i_3_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[0] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[0]),
        .Q(data0[0]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[1] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[1]),
        .Q(data0[1]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[2] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[2]),
        .Q(data0[2]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[3] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[3]),
        .Q(data0[3]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[4] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[4]),
        .Q(data0[4]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[5] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[5]),
        .Q(data0[5]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[6] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[6]),
        .Q(data0[6]));
  FDCE #(
    .INIT(1'b0)) 
    \success_data_reg[7] 
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(wd[7]),
        .Q(\success_data_reg_n_0_[7] ));
  FDCE #(
    .INIT(1'b0)) 
    success_reg_reg
       (.C(cpu_clk),
        .CE(u_top_n_22),
        .CLR(reset_cpu),
        .D(MemWrite),
        .Q(data0[7]));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \sum_data[7]_i_2 
       (.I0(u_top_n_13),
        .I1(u_top_n_12),
        .I2(u_top_n_9),
        .I3(u_top_n_8),
        .I4(u_top_n_10),
        .I5(u_top_n_11),
        .O(\sum_data[7]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[0] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[0]),
        .Q(\sum_data_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[1] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[1]),
        .Q(\sum_data_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[2] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[2]),
        .Q(\sum_data_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[3] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[3]),
        .Q(\sum_data_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[4] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[4]),
        .Q(\sum_data_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[5] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[5]),
        .Q(\sum_data_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[6] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[6]),
        .Q(\sum_data_reg_n_0_[6] ));
  FDCE #(
    .INIT(1'b0)) 
    \sum_data_reg[7] 
       (.C(cpu_clk),
        .CE(u_top_n_24),
        .CLR(reset_cpu),
        .D(wd[7]),
        .Q(\sum_data_reg_n_0_[7] ));
  top u_top
       (.E(u_top_n_22),
        .\LEDS[3] (\LEDS_OBUF[3]_inst_i_2_n_0 ),
        .\LEDS[4] (\LEDS_OBUF[4]_inst_i_4_n_0 ),
        .\LEDS[5] (\LEDS_OBUF[5]_inst_i_4_n_0 ),
        .\LEDS[5]_0 (\LEDS_OBUF[5]_inst_i_3_n_0 ),
        .\LEDS[6] (\LEDS_OBUF[6]_inst_i_4_n_0 ),
        .\LEDS[7] (\LEDS_OBUF[7]_inst_i_5_n_0 ),
        .\LEDS[7]_0 (\LEDS_OBUF[7]_inst_i_2_n_0 ),
        .LEDS_OBUF(LEDS_OBUF),
        .\LEDS_OBUF[2]_inst_i_3 (\LEDS_OBUF[2]_inst_i_8_n_0 ),
        .\LEDS_OBUF[6]_inst_i_1 (data0[6:0]),
        .\LEDS_OBUF[7]_inst_i_1 ({\sum_data_reg_n_0_[7] ,\sum_data_reg_n_0_[6] ,\sum_data_reg_n_0_[5] ,\sum_data_reg_n_0_[4] ,\sum_data_reg_n_0_[3] ,\sum_data_reg_n_0_[2] ,\sum_data_reg_n_0_[1] ,\sum_data_reg_n_0_[0] }),
        .MemWrite(MemWrite),
        .O({u_top_n_8,u_top_n_9}),
        .Q(reset_cpu),
        .SW_IBUF(SW_IBUF),
        .cpu_clk(cpu_clk),
        .mem_reg_r1_0_15_0_5_i_39({u_top_n_10,u_top_n_11,u_top_n_12,u_top_n_13}),
        .\q_reg[3] (u_top_n_24),
        .\q_reg[9] (wd),
        .success_reg_reg(\success_data[7]_i_3_n_0 ),
        .\sum_data_reg[0] (\sum_data[7]_i_2_n_0 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
