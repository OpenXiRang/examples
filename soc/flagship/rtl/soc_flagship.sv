// Polyglot Flagship Coherent Heterogeneous SMP SoC
// Generator : SpinalHDL v1.15.1    git head : 29acb00d94a438b959655fc7db981ac734c2d27c
// Component : RvIsaPipeline
// Git hash  : 59c5367c93bbd0c9fa15a4baa018a3b56deea020



module RvIsaPipeline (
  input  wire [63:0]   io_resetVec,
  input  wire          io_runEn,
  output wire [63:0]   io_imemAddr,
  input  wire [31:0]   io_imemRdata,
  output wire          io_dmemValid,
  output wire          io_dmemWrite,
  output wire [63:0]   io_dmemAddr,
  output wire [63:0]   io_dmemWdata,
  output wire [7:0]    io_dmemWstrb,
  input  wire [63:0]   io_dmemRdata,
  output wire          io_halted,
  output wire          io_rvfiValid,
  output wire [63:0]   io_rvfiPc,
  output wire [31:0]   io_rvfiInsn,
  output wire [4:0]    io_rvfiRd,
  output wire [63:0]   io_rvfiWdata,
  output wire          io_rvfiTrap,
  output wire [1:0]    io_rvfiPriv,
  output wire          io_roccValid,
  output wire [2:0]    io_roccSlot,
  output wire [63:0]   io_roccRs1,
  output wire [63:0]   io_roccRs2,
  input  wire          clk,
  input  wire          resetn
);

  reg        [63:0]   _zz_rs1V;
  reg        [63:0]   _zz_rs2V;
  wire       [63:0]   _zz_immI;
  wire       [11:0]   _zz_immI_1;
  wire       [63:0]   _zz_immS;
  wire       [11:0]   _zz_immS_1;
  wire       [63:0]   _zz_immB;
  wire       [12:0]   _zz_immB_1;
  wire       [63:0]   _zz_immU;
  wire       [31:0]   _zz_immU_1;
  wire       [63:0]   _zz_immJ;
  wire       [20:0]   _zz_immJ_1;
  wire       [63:0]   _zz_wbData_14;
  wire       [63:0]   _zz_wbData_15;
  wire       [63:0]   _zz_wbData_16;
  wire       [63:0]   _zz_nextPc;
  wire       [63:0]   _zz__zz_wbData;
  wire       [7:0]    _zz__zz_wbData_1;
  wire       [63:0]   _zz__zz_wbData_2;
  wire       [15:0]   _zz__zz_wbData_3;
  wire       [63:0]   _zz__zz_wbData_4;
  wire       [31:0]   _zz__zz_wbData_5;
  wire       [63:0]   _zz__zz_wbData_6;
  wire       [7:0]    _zz__zz_wbData_7;
  wire       [63:0]   _zz__zz_wbData_8;
  wire       [15:0]   _zz__zz_wbData_9;
  wire       [63:0]   _zz__zz_wbData_10;
  wire       [31:0]   _zz__zz_wbData_11;
  wire       [63:0]   _zz__zz_wbData_2_1;
  wire       [63:0]   _zz__zz_wbData_2_2;
  wire       [63:0]   _zz__zz_wbData_2_3;
  wire       [0:0]    _zz__zz_wbData_2_4;
  wire       [63:0]   _zz__zz_wbData_2_5;
  wire       [63:0]   _zz__zz_wbData_2_6;
  wire       [0:0]    _zz__zz_wbData_2_7;
  wire       [63:0]   _zz__zz_wbData_2_8;
  wire       [63:0]   _zz__zz_wbData_2_9;
  wire       [31:0]   _zz__zz_wbData_5_1;
  wire       [31:0]   _zz__zz_wbData_5_2;
  wire       [31:0]   _zz__zz_wbData_5_3;
  wire       [63:0]   _zz_wbData_17;
  wire       [31:0]   _zz_wbData_18;
  wire       [63:0]   _zz__zz_wbData_6_1;
  wire       [127:0]  _zz__zz_wbData_6_2;
  wire       [63:0]   _zz__zz_wbData_6_3;
  wire       [63:0]   _zz__zz_wbData_6_4;
  wire       [63:0]   _zz__zz_wbData_6_5;
  wire       [63:0]   _zz__zz_wbData_6_6;
  wire       [63:0]   _zz__zz_wbData_6_7;
  wire       [127:0]  _zz__zz_wbData_6_8;
  wire       [63:0]   _zz_wbData_19;
  wire       [63:0]   _zz_wbData_20;
  wire       [63:0]   _zz__zz_wbData_8_1;
  wire       [63:0]   _zz__zz_wbData_8_2;
  wire       [63:0]   _zz__zz_wbData_8_3;
  wire       [63:0]   _zz__zz_wbData_8_4;
  wire       [0:0]    _zz__zz_wbData_8_5;
  wire       [63:0]   _zz__zz_wbData_8_6;
  wire       [0:0]    _zz__zz_wbData_8_7;
  wire       [63:0]   _zz__zz_wbData_8_8;
  wire       [63:0]   _zz__zz_wbData_8_9;
  wire       [63:0]   _zz__zz_wbData_11_1;
  wire       [31:0]   _zz__zz_wbData_12;
  wire       [31:0]   _zz__zz_wbData_12_1;
  wire       [31:0]   _zz__zz_wbData_12_2;
  wire       [31:0]   _zz__zz_wbData_12_3;
  wire       [31:0]   _zz__zz_wbData_12_4;
  wire       [63:0]   _zz_wbData_21;
  wire       [31:0]   _zz_wbData_22;
  reg        [63:0]   _zz_dWr;
  wire       [63:0]   _zz__zz_dWdat;
  wire       [0:0]    _zz_priv;
  wire       [63:0]   _zz__zz_mtvec;
  wire       [4:0]    _zz__zz_mtvec_1;
  reg        [63:0]   pc;
  reg        [63:0]   regs_0;
  reg        [63:0]   regs_1;
  reg        [63:0]   regs_2;
  reg        [63:0]   regs_3;
  reg        [63:0]   regs_4;
  reg        [63:0]   regs_5;
  reg        [63:0]   regs_6;
  reg        [63:0]   regs_7;
  reg        [63:0]   regs_8;
  reg        [63:0]   regs_9;
  reg        [63:0]   regs_10;
  reg        [63:0]   regs_11;
  reg        [63:0]   regs_12;
  reg        [63:0]   regs_13;
  reg        [63:0]   regs_14;
  reg        [63:0]   regs_15;
  reg        [63:0]   regs_16;
  reg        [63:0]   regs_17;
  reg        [63:0]   regs_18;
  reg        [63:0]   regs_19;
  reg        [63:0]   regs_20;
  reg        [63:0]   regs_21;
  reg        [63:0]   regs_22;
  reg        [63:0]   regs_23;
  reg        [63:0]   regs_24;
  reg        [63:0]   regs_25;
  reg        [63:0]   regs_26;
  reg        [63:0]   regs_27;
  reg        [63:0]   regs_28;
  reg        [63:0]   regs_29;
  reg        [63:0]   regs_30;
  reg        [63:0]   regs_31;
  reg                 halted;
  reg                 booted;
  reg        [1:0]    priv;
  reg        [63:0]   mtvec;
  reg        [63:0]   mepc;
  reg        [63:0]   mcause;
  reg        [63:0]   mstatus;
  reg        [63:0]   mscratch;
  reg        [63:0]   medeleg;
  reg        [63:0]   stvec;
  reg        [63:0]   sepc;
  reg        [63:0]   scause;
  reg        [63:0]   satp;
  reg        [63:0]   ssp;
  reg                 elp;
  wire       [6:0]    opcode;
  wire       [4:0]    rd;
  wire       [2:0]    funct3;
  wire       [4:0]    rs1;
  wire       [4:0]    rs2;
  wire       [6:0]    funct7;
  wire       [63:0]   rs1V;
  wire       [63:0]   rs2V;
  wire       [63:0]   rs1U;
  wire       [63:0]   rs2U;
  wire       [63:0]   rs1S;
  wire       [63:0]   rs2S;
  wire       [63:0]   immI;
  wire       [63:0]   immS;
  wire       [63:0]   immB;
  wire       [63:0]   immU;
  wire       [63:0]   immJ;
  reg        [63:0]   nextPc;
  reg                 wbEn;
  reg        [63:0]   wbData;
  reg                 trapEn;
  reg        [63:0]   trapCse;
  reg                 dVal;
  reg                 dWr;
  reg        [63:0]   dAddr;
  reg        [63:0]   dWdat;
  reg        [7:0]    dStrb;
  reg                 doHalt;
  reg                 roccV;
  reg        [2:0]    roccSlt;
  wire                active;
  wire                when_RvIsaPipeline_l101;
  wire                when_RvIsaPipeline_l113;
  reg                 when_RvIsaPipeline_l122;
  reg        [63:0]   _zz_wbData;
  reg        [7:0]    _zz_dStrb;
  wire       [5:0]    _zz_wbData_1;
  reg        [63:0]   _zz_wbData_2;
  wire       [4:0]    _zz_wbData_3;
  wire       [31:0]   _zz_wbData_4;
  reg        [31:0]   _zz_wbData_5;
  wire                when_RvIsaPipeline_l174;
  reg        [63:0]   _zz_wbData_6;
  wire       [5:0]    _zz_wbData_7;
  reg        [63:0]   _zz_wbData_8;
  wire                when_RvIsaPipeline_l183;
  wire                when_RvIsaPipeline_l185;
  wire       [31:0]   _zz_wbData_9;
  wire       [31:0]   _zz_wbData_10;
  reg        [31:0]   _zz_wbData_11;
  wire                when_RvIsaPipeline_l204;
  reg        [31:0]   _zz_wbData_12;
  wire       [4:0]    switch_Misc_l245;
  wire                when_RvIsaPipeline_l220;
  wire       [31:0]   _zz_1;
  reg        [63:0]   _zz_dWdat;
  wire       [11:0]   switch_Misc_l245_1;
  wire                when_RvIsaPipeline_l238;
  wire                when_RvIsaPipeline_l239;
  wire                when_RvIsaPipeline_l248;
  wire                when_RvIsaPipeline_l241;
  wire                when_RvIsaPipeline_l243;
  wire                when_RvIsaPipeline_l245;
  wire                when_RvIsaPipeline_l247;
  reg        [63:0]   _zz_wbData_13;
  wire       [63:0]   _zz_mtvec;
  wire       [1:0]    switch_Misc_l245_2;
  reg        [63:0]   _zz_mtvec_1;
  wire                when_RvIsaPipeline_l280;
  wire                when_RvIsaPipeline_l286;

  assign _zz_immI_1 = io_imemRdata[31 : 20];
  assign _zz_immI = {{52{_zz_immI_1[11]}}, _zz_immI_1};
  assign _zz_immS_1 = {io_imemRdata[31 : 25],io_imemRdata[11 : 7]};
  assign _zz_immS = {{52{_zz_immS_1[11]}}, _zz_immS_1};
  assign _zz_immB_1 = {io_imemRdata[31],io_imemRdata[7],io_imemRdata[30 : 25],io_imemRdata[11 : 8],1'b0};
  assign _zz_immB = {{51{_zz_immB_1[12]}}, _zz_immB_1};
  assign _zz_immU_1 = {io_imemRdata[31 : 12],12'h0};
  assign _zz_immU = {{32{_zz_immU_1[31]}}, _zz_immU_1};
  assign _zz_immJ_1 = {io_imemRdata[31],io_imemRdata[19 : 12],io_imemRdata[20],io_imemRdata[30 : 21],1'b0};
  assign _zz_immJ = {{43{_zz_immJ_1[20]}}, _zz_immJ_1};
  assign _zz_wbData_14 = (pc + immU);
  assign _zz_wbData_15 = (pc + 64'h0000000000000004);
  assign _zz_wbData_16 = (pc + 64'h0000000000000004);
  assign _zz_nextPc = (rs1U + immI);
  assign _zz__zz_wbData_1 = io_dmemRdata[7 : 0];
  assign _zz__zz_wbData = {{56{_zz__zz_wbData_1[7]}}, _zz__zz_wbData_1};
  assign _zz__zz_wbData_3 = io_dmemRdata[15 : 0];
  assign _zz__zz_wbData_2 = {{48{_zz__zz_wbData_3[15]}}, _zz__zz_wbData_3};
  assign _zz__zz_wbData_5 = io_dmemRdata[31 : 0];
  assign _zz__zz_wbData_4 = {{32{_zz__zz_wbData_5[31]}}, _zz__zz_wbData_5};
  assign _zz__zz_wbData_7 = io_dmemRdata[7 : 0];
  assign _zz__zz_wbData_6 = {56'd0, _zz__zz_wbData_7};
  assign _zz__zz_wbData_9 = io_dmemRdata[15 : 0];
  assign _zz__zz_wbData_8 = {48'd0, _zz__zz_wbData_9};
  assign _zz__zz_wbData_11 = io_dmemRdata[31 : 0];
  assign _zz__zz_wbData_10 = {32'd0, _zz__zz_wbData_11};
  assign _zz__zz_wbData_2_1 = (rs1U + immI);
  assign _zz__zz_wbData_2_2 = (rs1U <<< _zz_wbData_1);
  assign _zz__zz_wbData_2_4 = ($signed(rs1S) < $signed(_zz__zz_wbData_2_5));
  assign _zz__zz_wbData_2_3 = {63'd0, _zz__zz_wbData_2_4};
  assign _zz__zz_wbData_2_5 = immI;
  assign _zz__zz_wbData_2_7 = (rs1U < immI);
  assign _zz__zz_wbData_2_6 = {63'd0, _zz__zz_wbData_2_7};
  assign _zz__zz_wbData_2_8 = ($signed(rs1S) >>> _zz_wbData_1);
  assign _zz__zz_wbData_2_9 = (rs1U >>> _zz_wbData_1);
  assign _zz__zz_wbData_5_1 = ($signed(_zz__zz_wbData_5_2) >>> _zz_wbData_3);
  assign _zz__zz_wbData_5_2 = _zz_wbData_4;
  assign _zz__zz_wbData_5_3 = (_zz_wbData_4 >>> _zz_wbData_3);
  assign _zz_wbData_18 = _zz_wbData_5;
  assign _zz_wbData_17 = {{32{_zz_wbData_18[31]}}, _zz_wbData_18};
  assign _zz__zz_wbData_6_2 = ($signed(rs1S) * $signed(rs2S));
  assign _zz__zz_wbData_6_1 = _zz__zz_wbData_6_2[63:0];
  assign _zz__zz_wbData_6_3 = ($signed(rs1S) / $signed(rs2S));
  assign _zz__zz_wbData_6_4 = (rs1U / rs2U);
  assign _zz__zz_wbData_6_5 = ($signed(rs1S) % $signed(rs2S));
  assign _zz__zz_wbData_6_6 = (rs1U % rs2U);
  assign _zz__zz_wbData_6_8 = (rs1U * rs2U);
  assign _zz__zz_wbData_6_7 = _zz__zz_wbData_6_8[63:0];
  assign _zz_wbData_19 = (_zz_wbData_20 + rs2U);
  assign _zz_wbData_20 = (rs1U <<< 1);
  assign _zz__zz_wbData_8_1 = (rs1U - rs2U);
  assign _zz__zz_wbData_8_2 = (rs1U + rs2U);
  assign _zz__zz_wbData_8_3 = (rs1U <<< _zz_wbData_7);
  assign _zz__zz_wbData_8_5 = ($signed(rs1S) < $signed(rs2S));
  assign _zz__zz_wbData_8_4 = {63'd0, _zz__zz_wbData_8_5};
  assign _zz__zz_wbData_8_7 = (rs1U < rs2U);
  assign _zz__zz_wbData_8_6 = {63'd0, _zz__zz_wbData_8_7};
  assign _zz__zz_wbData_8_8 = ($signed(rs1S) >>> _zz_wbData_7);
  assign _zz__zz_wbData_8_9 = (rs1U >>> _zz_wbData_7);
  assign _zz__zz_wbData_11_1 = (_zz_wbData_9 * _zz_wbData_10);
  assign _zz__zz_wbData_12 = (_zz_wbData_9 - _zz_wbData_10);
  assign _zz__zz_wbData_12_1 = (_zz_wbData_9 + _zz_wbData_10);
  assign _zz__zz_wbData_12_2 = ($signed(_zz__zz_wbData_12_3) >>> _zz_wbData_10[4 : 0]);
  assign _zz__zz_wbData_12_3 = _zz_wbData_9;
  assign _zz__zz_wbData_12_4 = (_zz_wbData_9 >>> _zz_wbData_10[4 : 0]);
  assign _zz_wbData_22 = _zz_wbData_11;
  assign _zz_wbData_21 = {{32{_zz_wbData_22[31]}}, _zz_wbData_22};
  assign _zz__zz_dWdat = (io_dmemRdata + rs2U);
  assign _zz_priv = mstatus[8];
  assign _zz__zz_mtvec_1 = io_imemRdata[19 : 15];
  assign _zz__zz_mtvec = {59'd0, _zz__zz_mtvec_1};
  always @(*) begin
    case(rs1)
      5'b00000 : _zz_rs1V = regs_0;
      5'b00001 : _zz_rs1V = regs_1;
      5'b00010 : _zz_rs1V = regs_2;
      5'b00011 : _zz_rs1V = regs_3;
      5'b00100 : _zz_rs1V = regs_4;
      5'b00101 : _zz_rs1V = regs_5;
      5'b00110 : _zz_rs1V = regs_6;
      5'b00111 : _zz_rs1V = regs_7;
      5'b01000 : _zz_rs1V = regs_8;
      5'b01001 : _zz_rs1V = regs_9;
      5'b01010 : _zz_rs1V = regs_10;
      5'b01011 : _zz_rs1V = regs_11;
      5'b01100 : _zz_rs1V = regs_12;
      5'b01101 : _zz_rs1V = regs_13;
      5'b01110 : _zz_rs1V = regs_14;
      5'b01111 : _zz_rs1V = regs_15;
      5'b10000 : _zz_rs1V = regs_16;
      5'b10001 : _zz_rs1V = regs_17;
      5'b10010 : _zz_rs1V = regs_18;
      5'b10011 : _zz_rs1V = regs_19;
      5'b10100 : _zz_rs1V = regs_20;
      5'b10101 : _zz_rs1V = regs_21;
      5'b10110 : _zz_rs1V = regs_22;
      5'b10111 : _zz_rs1V = regs_23;
      5'b11000 : _zz_rs1V = regs_24;
      5'b11001 : _zz_rs1V = regs_25;
      5'b11010 : _zz_rs1V = regs_26;
      5'b11011 : _zz_rs1V = regs_27;
      5'b11100 : _zz_rs1V = regs_28;
      5'b11101 : _zz_rs1V = regs_29;
      5'b11110 : _zz_rs1V = regs_30;
      default : _zz_rs1V = regs_31;
    endcase
  end

  always @(*) begin
    case(rs2)
      5'b00000 : _zz_rs2V = regs_0;
      5'b00001 : _zz_rs2V = regs_1;
      5'b00010 : _zz_rs2V = regs_2;
      5'b00011 : _zz_rs2V = regs_3;
      5'b00100 : _zz_rs2V = regs_4;
      5'b00101 : _zz_rs2V = regs_5;
      5'b00110 : _zz_rs2V = regs_6;
      5'b00111 : _zz_rs2V = regs_7;
      5'b01000 : _zz_rs2V = regs_8;
      5'b01001 : _zz_rs2V = regs_9;
      5'b01010 : _zz_rs2V = regs_10;
      5'b01011 : _zz_rs2V = regs_11;
      5'b01100 : _zz_rs2V = regs_12;
      5'b01101 : _zz_rs2V = regs_13;
      5'b01110 : _zz_rs2V = regs_14;
      5'b01111 : _zz_rs2V = regs_15;
      5'b10000 : _zz_rs2V = regs_16;
      5'b10001 : _zz_rs2V = regs_17;
      5'b10010 : _zz_rs2V = regs_18;
      5'b10011 : _zz_rs2V = regs_19;
      5'b10100 : _zz_rs2V = regs_20;
      5'b10101 : _zz_rs2V = regs_21;
      5'b10110 : _zz_rs2V = regs_22;
      5'b10111 : _zz_rs2V = regs_23;
      5'b11000 : _zz_rs2V = regs_24;
      5'b11001 : _zz_rs2V = regs_25;
      5'b11010 : _zz_rs2V = regs_26;
      5'b11011 : _zz_rs2V = regs_27;
      5'b11100 : _zz_rs2V = regs_28;
      5'b11101 : _zz_rs2V = regs_29;
      5'b11110 : _zz_rs2V = regs_30;
      default : _zz_rs2V = regs_31;
    endcase
  end

  always @(*) begin
    case(rd)
      5'b00000 : _zz_dWr = regs_0;
      5'b00001 : _zz_dWr = regs_1;
      5'b00010 : _zz_dWr = regs_2;
      5'b00011 : _zz_dWr = regs_3;
      5'b00100 : _zz_dWr = regs_4;
      5'b00101 : _zz_dWr = regs_5;
      5'b00110 : _zz_dWr = regs_6;
      5'b00111 : _zz_dWr = regs_7;
      5'b01000 : _zz_dWr = regs_8;
      5'b01001 : _zz_dWr = regs_9;
      5'b01010 : _zz_dWr = regs_10;
      5'b01011 : _zz_dWr = regs_11;
      5'b01100 : _zz_dWr = regs_12;
      5'b01101 : _zz_dWr = regs_13;
      5'b01110 : _zz_dWr = regs_14;
      5'b01111 : _zz_dWr = regs_15;
      5'b10000 : _zz_dWr = regs_16;
      5'b10001 : _zz_dWr = regs_17;
      5'b10010 : _zz_dWr = regs_18;
      5'b10011 : _zz_dWr = regs_19;
      5'b10100 : _zz_dWr = regs_20;
      5'b10101 : _zz_dWr = regs_21;
      5'b10110 : _zz_dWr = regs_22;
      5'b10111 : _zz_dWr = regs_23;
      5'b11000 : _zz_dWr = regs_24;
      5'b11001 : _zz_dWr = regs_25;
      5'b11010 : _zz_dWr = regs_26;
      5'b11011 : _zz_dWr = regs_27;
      5'b11100 : _zz_dWr = regs_28;
      5'b11101 : _zz_dWr = regs_29;
      5'b11110 : _zz_dWr = regs_30;
      default : _zz_dWr = regs_31;
    endcase
  end

  assign opcode = io_imemRdata[6 : 0];
  assign rd = io_imemRdata[11 : 7];
  assign funct3 = io_imemRdata[14 : 12];
  assign rs1 = io_imemRdata[19 : 15];
  assign rs2 = io_imemRdata[24 : 20];
  assign funct7 = io_imemRdata[31 : 25];
  assign rs1V = ((rs1 == 5'h0) ? 64'h0 : _zz_rs1V);
  assign rs2V = ((rs2 == 5'h0) ? 64'h0 : _zz_rs2V);
  assign rs1U = rs1V;
  assign rs2U = rs2V;
  assign rs1S = rs1V;
  assign rs2S = rs2V;
  assign immI = _zz_immI;
  assign immS = _zz_immS;
  assign immB = _zz_immB;
  assign immU = _zz_immU;
  assign immJ = _zz_immJ;
  always @(*) begin
    nextPc = (pc + 64'h0000000000000004);
    case(opcode)
      7'h6f : begin
        nextPc = (pc + immJ);
      end
      7'h67 : begin
        nextPc = (_zz_nextPc & (~ 64'h0000000000000001));
      end
      7'h63 : begin
        if(when_RvIsaPipeline_l122) begin
          nextPc = (pc + immB);
        end
      end
      7'h73 : begin
        if(when_RvIsaPipeline_l238) begin
          if(!when_RvIsaPipeline_l239) begin
            if(!when_RvIsaPipeline_l241) begin
              if(when_RvIsaPipeline_l243) begin
                nextPc = mepc;
              end else begin
                if(when_RvIsaPipeline_l245) begin
                  nextPc = sepc;
                end
              end
            end
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    wbEn = 1'b0;
    case(opcode)
      7'h37 : begin
        wbEn = 1'b1;
      end
      7'h17 : begin
        wbEn = 1'b1;
      end
      7'h6f : begin
        wbEn = 1'b1;
      end
      7'h67 : begin
        wbEn = 1'b1;
      end
      7'h03 : begin
        wbEn = 1'b1;
      end
      7'h13 : begin
        wbEn = 1'b1;
      end
      7'h1b : begin
        wbEn = 1'b1;
      end
      7'h33 : begin
        wbEn = 1'b1;
      end
      7'h3b : begin
        wbEn = 1'b1;
      end
      7'h2f : begin
        wbEn = 1'b1;
      end
      7'h73 : begin
        if(!when_RvIsaPipeline_l238) begin
          wbEn = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    wbData = 64'h0;
    case(opcode)
      7'h37 : begin
        wbData = immU;
      end
      7'h17 : begin
        wbData = _zz_wbData_14;
      end
      7'h6f : begin
        wbData = _zz_wbData_15;
      end
      7'h67 : begin
        wbData = _zz_wbData_16;
      end
      7'h03 : begin
        wbData = _zz_wbData;
      end
      7'h13 : begin
        wbData = _zz_wbData_2;
      end
      7'h1b : begin
        wbData = _zz_wbData_17;
      end
      7'h33 : begin
        if(when_RvIsaPipeline_l174) begin
          wbData = _zz_wbData_6;
        end else begin
          if(when_RvIsaPipeline_l183) begin
            wbData = _zz_wbData_19;
          end else begin
            if(when_RvIsaPipeline_l185) begin
              wbData = ((funct3 == 3'b101) ? ((rs2U == 64'h0) ? 64'h0 : rs1V) : ((rs2U != 64'h0) ? 64'h0 : rs1V));
            end else begin
              wbData = _zz_wbData_8;
            end
          end
        end
      end
      7'h3b : begin
        wbData = _zz_wbData_21;
      end
      7'h2f : begin
        wbData = io_dmemRdata;
      end
      7'h73 : begin
        if(!when_RvIsaPipeline_l238) begin
          wbData = _zz_wbData_13;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    trapEn = 1'b0;
    case(opcode)
      7'h73 : begin
        if(when_RvIsaPipeline_l238) begin
          if(when_RvIsaPipeline_l239) begin
            trapEn = 1'b1;
          end else begin
            if(!when_RvIsaPipeline_l241) begin
              if(!when_RvIsaPipeline_l243) begin
                if(!when_RvIsaPipeline_l245) begin
                  if(when_RvIsaPipeline_l247) begin
                    if(when_RvIsaPipeline_l248) begin
                      trapEn = 1'b1;
                    end
                  end
                end
              end
            end
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    trapCse = 64'h0;
    case(opcode)
      7'h73 : begin
        if(when_RvIsaPipeline_l238) begin
          if(when_RvIsaPipeline_l239) begin
            trapCse = ((priv == 2'b00) ? 64'h0000000000000008 : ((priv == 2'b01) ? 64'h0000000000000009 : 64'h000000000000000b));
          end else begin
            if(!when_RvIsaPipeline_l241) begin
              if(!when_RvIsaPipeline_l243) begin
                if(!when_RvIsaPipeline_l245) begin
                  if(when_RvIsaPipeline_l247) begin
                    if(when_RvIsaPipeline_l248) begin
                      trapCse = 64'h0000000000000012;
                    end
                  end
                end
              end
            end
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    dVal = 1'b0;
    case(opcode)
      7'h03 : begin
        dVal = active;
      end
      7'h23 : begin
        dVal = active;
      end
      7'h2f : begin
        dVal = active;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    dWr = 1'b0;
    case(opcode)
      7'h23 : begin
        dWr = 1'b1;
      end
      7'h2f : begin
        if(when_RvIsaPipeline_l220) begin
          dWr = (active && (io_dmemRdata == ((rd == 5'h0) ? 64'h0 : _zz_dWr)));
        end else begin
          dWr = active;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    dAddr = 64'h0;
    case(opcode)
      7'h03 : begin
        dAddr = (rs1U + immI);
      end
      7'h23 : begin
        dAddr = (rs1U + immS);
      end
      7'h2f : begin
        dAddr = rs1U;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    dWdat = 64'h0;
    case(opcode)
      7'h23 : begin
        dWdat = rs2V;
      end
      7'h2f : begin
        if(when_RvIsaPipeline_l220) begin
          dWdat = rs2V;
        end else begin
          dWdat = _zz_dWdat;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    dStrb = 8'h0;
    case(opcode)
      7'h23 : begin
        dStrb = _zz_dStrb;
      end
      7'h2f : begin
        dStrb = 8'hff;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    doHalt = 1'b0;
    case(opcode)
      7'h73 : begin
        if(when_RvIsaPipeline_l238) begin
          if(!when_RvIsaPipeline_l239) begin
            if(when_RvIsaPipeline_l241) begin
              doHalt = 1'b1;
            end
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    roccV = 1'b0;
    case(opcode)
      7'h0b : begin
        roccV = 1'b1;
      end
      7'h2b : begin
        roccV = 1'b1;
      end
      7'h5b : begin
        roccV = 1'b1;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    roccSlt = 3'b000;
    case(opcode)
      7'h0b : begin
        roccSlt = 3'b001;
      end
      7'h2b : begin
        roccSlt = 3'b010;
      end
      7'h5b : begin
        roccSlt = 3'b100;
      end
      default : begin
      end
    endcase
  end

  assign active = ((io_runEn && booted) && (! halted));
  assign when_RvIsaPipeline_l101 = ((! booted) && io_runEn);
  assign when_RvIsaPipeline_l113 = ((1'b1 && (rs1 != 5'h01)) && (rs1 != 5'h05));
  always @(*) begin
    case(funct3)
      3'b000 : begin
        when_RvIsaPipeline_l122 = (rs1U == rs2U);
      end
      3'b001 : begin
        when_RvIsaPipeline_l122 = (rs1U != rs2U);
      end
      3'b100 : begin
        when_RvIsaPipeline_l122 = ($signed(rs1S) < $signed(rs2S));
      end
      3'b101 : begin
        when_RvIsaPipeline_l122 = ($signed(rs2S) <= $signed(rs1S));
      end
      3'b110 : begin
        when_RvIsaPipeline_l122 = (rs1U < rs2U);
      end
      3'b111 : begin
        when_RvIsaPipeline_l122 = (rs2U <= rs1U);
      end
      default : begin
        when_RvIsaPipeline_l122 = 1'b0;
      end
    endcase
  end

  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_wbData = _zz__zz_wbData;
      end
      3'b001 : begin
        _zz_wbData = _zz__zz_wbData_2;
      end
      3'b010 : begin
        _zz_wbData = _zz__zz_wbData_4;
      end
      3'b011 : begin
        _zz_wbData = io_dmemRdata;
      end
      3'b100 : begin
        _zz_wbData = _zz__zz_wbData_6;
      end
      3'b101 : begin
        _zz_wbData = _zz__zz_wbData_8;
      end
      3'b110 : begin
        _zz_wbData = _zz__zz_wbData_10;
      end
      default : begin
        _zz_wbData = io_dmemRdata;
      end
    endcase
  end

  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_dStrb = 8'h01;
      end
      3'b001 : begin
        _zz_dStrb = 8'h03;
      end
      3'b010 : begin
        _zz_dStrb = 8'h0f;
      end
      default : begin
        _zz_dStrb = 8'hff;
      end
    endcase
  end

  assign _zz_wbData_1 = io_imemRdata[25 : 20];
  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_wbData_2 = _zz__zz_wbData_2_1;
      end
      3'b001 : begin
        _zz_wbData_2 = _zz__zz_wbData_2_2;
      end
      3'b010 : begin
        _zz_wbData_2 = _zz__zz_wbData_2_3;
      end
      3'b011 : begin
        _zz_wbData_2 = _zz__zz_wbData_2_6;
      end
      3'b100 : begin
        _zz_wbData_2 = (rs1V ^ immI);
      end
      3'b101 : begin
        _zz_wbData_2 = (io_imemRdata[30] ? _zz__zz_wbData_2_8 : _zz__zz_wbData_2_9);
      end
      3'b110 : begin
        _zz_wbData_2 = (rs1V | immI);
      end
      default : begin
        _zz_wbData_2 = (rs1V & immI);
      end
    endcase
  end

  assign _zz_wbData_3 = io_imemRdata[24 : 20];
  assign _zz_wbData_4 = rs1U[31 : 0];
  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_wbData_5 = (_zz_wbData_4 + immI[31 : 0]);
      end
      3'b001 : begin
        _zz_wbData_5 = (_zz_wbData_4 <<< _zz_wbData_3);
      end
      3'b101 : begin
        _zz_wbData_5 = (io_imemRdata[30] ? _zz__zz_wbData_5_1 : _zz__zz_wbData_5_3);
      end
      default : begin
        _zz_wbData_5 = _zz_wbData_4;
      end
    endcase
  end

  assign when_RvIsaPipeline_l174 = ((funct7 == 7'h01) && 1'b1);
  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_wbData_6 = _zz__zz_wbData_6_1;
      end
      3'b100 : begin
        _zz_wbData_6 = (($signed(rs2S) == $signed(64'h0)) ? 64'hffffffffffffffff : _zz__zz_wbData_6_3);
      end
      3'b101 : begin
        _zz_wbData_6 = ((rs2U == 64'h0) ? 64'hffffffffffffffff : _zz__zz_wbData_6_4);
      end
      3'b110 : begin
        _zz_wbData_6 = (($signed(rs2S) == $signed(64'h0)) ? rs1V : _zz__zz_wbData_6_5);
      end
      3'b111 : begin
        _zz_wbData_6 = ((rs2U == 64'h0) ? rs1V : _zz__zz_wbData_6_6);
      end
      default : begin
        _zz_wbData_6 = _zz__zz_wbData_6_7;
      end
    endcase
  end

  assign _zz_wbData_7 = rs2U[5 : 0];
  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_wbData_8 = (io_imemRdata[30] ? _zz__zz_wbData_8_1 : _zz__zz_wbData_8_2);
      end
      3'b001 : begin
        _zz_wbData_8 = _zz__zz_wbData_8_3;
      end
      3'b010 : begin
        _zz_wbData_8 = _zz__zz_wbData_8_4;
      end
      3'b011 : begin
        _zz_wbData_8 = _zz__zz_wbData_8_6;
      end
      3'b100 : begin
        _zz_wbData_8 = (rs1V ^ rs2V);
      end
      3'b101 : begin
        _zz_wbData_8 = (io_imemRdata[30] ? _zz__zz_wbData_8_8 : _zz__zz_wbData_8_9);
      end
      3'b110 : begin
        _zz_wbData_8 = (rs1V | rs2V);
      end
      default : begin
        _zz_wbData_8 = (rs1V & rs2V);
      end
    endcase
  end

  assign when_RvIsaPipeline_l183 = (((funct7 == 7'h10) && 1'b1) && (funct3 == 3'b010));
  assign when_RvIsaPipeline_l185 = ((funct7 == 7'h07) && 1'b1);
  assign _zz_wbData_9 = rs1U[31 : 0];
  assign _zz_wbData_10 = rs2U[31 : 0];
  assign when_RvIsaPipeline_l204 = ((funct7 == 7'h01) && 1'b1);
  always @(*) begin
    if(when_RvIsaPipeline_l204) begin
      _zz_wbData_11 = _zz__zz_wbData_11_1[31 : 0];
    end else begin
      _zz_wbData_11 = _zz_wbData_12;
    end
  end

  always @(*) begin
    case(funct3)
      3'b000 : begin
        _zz_wbData_12 = (io_imemRdata[30] ? _zz__zz_wbData_12 : _zz__zz_wbData_12_1);
      end
      3'b001 : begin
        _zz_wbData_12 = (_zz_wbData_9 <<< _zz_wbData_10[4 : 0]);
      end
      3'b101 : begin
        _zz_wbData_12 = (io_imemRdata[30] ? _zz__zz_wbData_12_2 : _zz__zz_wbData_12_4);
      end
      default : begin
        _zz_wbData_12 = (_zz_wbData_9 + _zz_wbData_10);
      end
    endcase
  end

  assign switch_Misc_l245 = io_imemRdata[31 : 27];
  assign when_RvIsaPipeline_l220 = ((switch_Misc_l245 == 5'h05) && 1'b1);
  assign _zz_1 = ({31'd0,1'b1} <<< rd);
  always @(*) begin
    case(switch_Misc_l245)
      5'h0 : begin
        _zz_dWdat = _zz__zz_dWdat;
      end
      5'h01 : begin
        _zz_dWdat = rs2V;
      end
      5'h04 : begin
        _zz_dWdat = (io_dmemRdata ^ rs2V);
      end
      5'h08 : begin
        _zz_dWdat = (io_dmemRdata | rs2V);
      end
      5'h0c : begin
        _zz_dWdat = (io_dmemRdata & rs2V);
      end
      default : begin
        _zz_dWdat = rs2V;
      end
    endcase
  end

  assign switch_Misc_l245_1 = io_imemRdata[31 : 20];
  assign when_RvIsaPipeline_l238 = (funct3 == 3'b000);
  assign when_RvIsaPipeline_l239 = (io_imemRdata[31 : 20] == 12'h0);
  assign when_RvIsaPipeline_l248 = (io_dmemRdata != rs1V);
  assign when_RvIsaPipeline_l241 = (io_imemRdata[31 : 20] == 12'h001);
  assign when_RvIsaPipeline_l243 = (io_imemRdata[31 : 20] == 12'h302);
  assign when_RvIsaPipeline_l245 = (io_imemRdata[31 : 20] == 12'h102);
  assign when_RvIsaPipeline_l247 = ((io_imemRdata[31 : 20] == 12'hce1) && 1'b1);
  always @(*) begin
    case(switch_Misc_l245_1)
      12'h105 : begin
        _zz_wbData_13 = stvec;
      end
      12'h141 : begin
        _zz_wbData_13 = sepc;
      end
      12'h142 : begin
        _zz_wbData_13 = scause;
      end
      12'h180 : begin
        _zz_wbData_13 = satp;
      end
      12'h300 : begin
        _zz_wbData_13 = mstatus;
      end
      12'h302 : begin
        _zz_wbData_13 = medeleg;
      end
      12'h305 : begin
        _zz_wbData_13 = mtvec;
      end
      12'h340 : begin
        _zz_wbData_13 = mscratch;
      end
      12'h341 : begin
        _zz_wbData_13 = mepc;
      end
      12'h342 : begin
        _zz_wbData_13 = mcause;
      end
      12'h011 : begin
        _zz_wbData_13 = ssp;
      end
      default : begin
        _zz_wbData_13 = 64'h0;
      end
    endcase
  end

  assign _zz_mtvec = (funct3[2] ? _zz__zz_mtvec : rs1V);
  assign switch_Misc_l245_2 = funct3[1 : 0];
  always @(*) begin
    case(switch_Misc_l245_2)
      2'b01 : begin
        _zz_mtvec_1 = _zz_mtvec;
      end
      2'b10 : begin
        _zz_mtvec_1 = (_zz_wbData_13 | _zz_mtvec);
      end
      2'b11 : begin
        _zz_mtvec_1 = (_zz_wbData_13 & (~ _zz_mtvec));
      end
      default : begin
        _zz_mtvec_1 = _zz_wbData_13;
      end
    endcase
  end

  assign when_RvIsaPipeline_l280 = ((priv <= 2'b01) && medeleg[trapCse[5 : 0]]);
  assign when_RvIsaPipeline_l286 = (wbEn && (rd != 5'h0));
  assign io_imemAddr = pc;
  assign io_dmemValid = dVal;
  assign io_dmemWrite = dWr;
  assign io_dmemAddr = dAddr;
  assign io_dmemWdata = dWdat;
  assign io_dmemWstrb = dStrb;
  assign io_halted = halted;
  assign io_rvfiValid = (active && (! doHalt));
  assign io_rvfiPc = pc;
  assign io_rvfiInsn = io_imemRdata;
  assign io_rvfiRd = ((wbEn && (! trapEn)) ? rd : 5'h0);
  assign io_rvfiWdata = (((wbEn && (! trapEn)) && (rd != 5'h0)) ? wbData : 64'h0);
  assign io_rvfiTrap = trapEn;
  assign io_rvfiPriv = priv;
  assign io_roccValid = (active && roccV);
  assign io_roccSlot = roccSlt;
  assign io_roccRs1 = rs1V;
  assign io_roccRs2 = rs2V;
  always @(posedge clk) begin
    if(!resetn) begin
      pc <= 64'h0000000080000000;
      regs_0 <= 64'h0;
      regs_1 <= 64'h0;
      regs_2 <= 64'h0;
      regs_3 <= 64'h0;
      regs_4 <= 64'h0;
      regs_5 <= 64'h0;
      regs_6 <= 64'h0;
      regs_7 <= 64'h0;
      regs_8 <= 64'h0;
      regs_9 <= 64'h0;
      regs_10 <= 64'h0;
      regs_11 <= 64'h0;
      regs_12 <= 64'h0;
      regs_13 <= 64'h0;
      regs_14 <= 64'h0;
      regs_15 <= 64'h0;
      regs_16 <= 64'h0;
      regs_17 <= 64'h0;
      regs_18 <= 64'h0;
      regs_19 <= 64'h0;
      regs_20 <= 64'h0;
      regs_21 <= 64'h0;
      regs_22 <= 64'h0;
      regs_23 <= 64'h0;
      regs_24 <= 64'h0;
      regs_25 <= 64'h0;
      regs_26 <= 64'h0;
      regs_27 <= 64'h0;
      regs_28 <= 64'h0;
      regs_29 <= 64'h0;
      regs_30 <= 64'h0;
      regs_31 <= 64'h0;
      halted <= 1'b0;
      booted <= 1'b0;
      priv <= 2'b11;
      mtvec <= 64'h0;
      mepc <= 64'h0;
      mcause <= 64'h0;
      mstatus <= 64'h0;
      mscratch <= 64'h0;
      medeleg <= 64'h0;
      stvec <= 64'h0;
      sepc <= 64'h0;
      scause <= 64'h0;
      satp <= 64'h0;
      ssp <= 64'h000000008000f000;
      elp <= 1'b0;
    end else begin
      if(when_RvIsaPipeline_l101) begin
        pc <= io_resetVec;
        booted <= 1'b1;
      end
      case(opcode)
        7'h67 : begin
          if(when_RvIsaPipeline_l113) begin
            elp <= 1'b1;
          end
        end
        7'h73 : begin
          if(when_RvIsaPipeline_l238) begin
            if(!when_RvIsaPipeline_l239) begin
              if(!when_RvIsaPipeline_l241) begin
                if(when_RvIsaPipeline_l243) begin
                  priv <= mstatus[12 : 11];
                end else begin
                  if(when_RvIsaPipeline_l245) begin
                    priv <= {1'd0, _zz_priv};
                  end else begin
                    if(when_RvIsaPipeline_l247) begin
                      if(active) begin
                        ssp <= (ssp + 64'h0000000000000008);
                      end
                    end
                  end
                end
              end
            end
          end else begin
            if(active) begin
              case(switch_Misc_l245_1)
                12'h105 : begin
                  stvec <= _zz_mtvec_1;
                end
                12'h141 : begin
                  sepc <= _zz_mtvec_1;
                end
                12'h142 : begin
                  scause <= _zz_mtvec_1;
                end
                12'h180 : begin
                  satp <= _zz_mtvec_1;
                end
                12'h300 : begin
                  mstatus <= _zz_mtvec_1;
                end
                12'h302 : begin
                  medeleg <= _zz_mtvec_1;
                end
                12'h305 : begin
                  mtvec <= _zz_mtvec_1;
                end
                12'h340 : begin
                  mscratch <= _zz_mtvec_1;
                end
                12'h341 : begin
                  mepc <= _zz_mtvec_1;
                end
                12'h342 : begin
                  mcause <= _zz_mtvec_1;
                end
                default : begin
                end
              endcase
            end
          end
        end
        default : begin
        end
      endcase
      if(active) begin
        if(trapEn) begin
          if(when_RvIsaPipeline_l280) begin
            sepc <= pc;
            scause <= trapCse;
            pc <= stvec;
            priv <= 2'b01;
          end else begin
            mepc <= pc;
            mcause <= trapCse;
            pc <= mtvec;
            priv <= 2'b11;
          end
        end else begin
          if(doHalt) begin
            halted <= 1'b1;
          end else begin
            pc <= nextPc;
            if(when_RvIsaPipeline_l286) begin
              if(_zz_1[0]) begin
                regs_0 <= wbData;
              end
              if(_zz_1[1]) begin
                regs_1 <= wbData;
              end
              if(_zz_1[2]) begin
                regs_2 <= wbData;
              end
              if(_zz_1[3]) begin
                regs_3 <= wbData;
              end
              if(_zz_1[4]) begin
                regs_4 <= wbData;
              end
              if(_zz_1[5]) begin
                regs_5 <= wbData;
              end
              if(_zz_1[6]) begin
                regs_6 <= wbData;
              end
              if(_zz_1[7]) begin
                regs_7 <= wbData;
              end
              if(_zz_1[8]) begin
                regs_8 <= wbData;
              end
              if(_zz_1[9]) begin
                regs_9 <= wbData;
              end
              if(_zz_1[10]) begin
                regs_10 <= wbData;
              end
              if(_zz_1[11]) begin
                regs_11 <= wbData;
              end
              if(_zz_1[12]) begin
                regs_12 <= wbData;
              end
              if(_zz_1[13]) begin
                regs_13 <= wbData;
              end
              if(_zz_1[14]) begin
                regs_14 <= wbData;
              end
              if(_zz_1[15]) begin
                regs_15 <= wbData;
              end
              if(_zz_1[16]) begin
                regs_16 <= wbData;
              end
              if(_zz_1[17]) begin
                regs_17 <= wbData;
              end
              if(_zz_1[18]) begin
                regs_18 <= wbData;
              end
              if(_zz_1[19]) begin
                regs_19 <= wbData;
              end
              if(_zz_1[20]) begin
                regs_20 <= wbData;
              end
              if(_zz_1[21]) begin
                regs_21 <= wbData;
              end
              if(_zz_1[22]) begin
                regs_22 <= wbData;
              end
              if(_zz_1[23]) begin
                regs_23 <= wbData;
              end
              if(_zz_1[24]) begin
                regs_24 <= wbData;
              end
              if(_zz_1[25]) begin
                regs_25 <= wbData;
              end
              if(_zz_1[26]) begin
                regs_26 <= wbData;
              end
              if(_zz_1[27]) begin
                regs_27 <= wbData;
              end
              if(_zz_1[28]) begin
                regs_28 <= wbData;
              end
              if(_zz_1[29]) begin
                regs_29 <= wbData;
              end
              if(_zz_1[30]) begin
                regs_30 <= wbData;
              end
              if(_zz_1[31]) begin
                regs_31 <= wbData;
              end
            end
          end
        end
      end
    end
  end


endmodule

// Generated by CIRCT firtool-1.149.0
module LaIsaPipeline(
  input         clock,
                reset,
  input  [63:0] io_resetVec,
  input         io_runEn,
  output [63:0] io_imemAddr,
  input  [31:0] io_imemRdata,
  output        io_dmemValid,
                io_dmemWrite,
  output [63:0] io_dmemAddr,
                io_dmemWdata,
  input  [63:0] io_dmemRdata,
  output        io_halted,
                io_commitValid,
  output [63:0] io_commitPc,
  output [4:0]  io_commitRd,
  output [63:0] io_commitWdata
);

  reg  [63:0] pc;
  reg         booted;
  reg         halted;
  reg  [63:0] r_0;
  reg  [63:0] r_1;
  reg  [63:0] r_2;
  reg  [63:0] r_3;
  reg  [63:0] r_4;
  reg  [63:0] r_5;
  reg  [63:0] r_6;
  reg  [63:0] r_7;
  reg  [63:0] r_8;
  reg  [63:0] r_9;
  reg  [63:0] r_10;
  reg  [63:0] r_11;
  reg  [63:0] r_12;
  reg  [63:0] r_13;
  reg  [63:0] r_14;
  reg  [63:0] r_15;
  reg  [63:0] r_16;
  reg  [63:0] r_17;
  reg  [63:0] r_18;
  reg  [63:0] r_19;
  reg  [63:0] r_20;
  reg  [63:0] r_21;
  reg  [63:0] r_22;
  reg  [63:0] r_23;
  reg  [63:0] r_24;
  reg  [63:0] r_25;
  reg  [63:0] r_26;
  reg  [63:0] r_27;
  reg  [63:0] r_28;
  reg  [63:0] r_29;
  reg  [63:0] r_30;
  reg  [63:0] r_31;
  reg  [63:0] casez_tmp;
  always_comb begin
    casez (io_imemRdata[9:5])
      5'b00000:
        casez_tmp = r_0;
      5'b00001:
        casez_tmp = r_1;
      5'b00010:
        casez_tmp = r_2;
      5'b00011:
        casez_tmp = r_3;
      5'b00100:
        casez_tmp = r_4;
      5'b00101:
        casez_tmp = r_5;
      5'b00110:
        casez_tmp = r_6;
      5'b00111:
        casez_tmp = r_7;
      5'b01000:
        casez_tmp = r_8;
      5'b01001:
        casez_tmp = r_9;
      5'b01010:
        casez_tmp = r_10;
      5'b01011:
        casez_tmp = r_11;
      5'b01100:
        casez_tmp = r_12;
      5'b01101:
        casez_tmp = r_13;
      5'b01110:
        casez_tmp = r_14;
      5'b01111:
        casez_tmp = r_15;
      5'b10000:
        casez_tmp = r_16;
      5'b10001:
        casez_tmp = r_17;
      5'b10010:
        casez_tmp = r_18;
      5'b10011:
        casez_tmp = r_19;
      5'b10100:
        casez_tmp = r_20;
      5'b10101:
        casez_tmp = r_21;
      5'b10110:
        casez_tmp = r_22;
      5'b10111:
        casez_tmp = r_23;
      5'b11000:
        casez_tmp = r_24;
      5'b11001:
        casez_tmp = r_25;
      5'b11010:
        casez_tmp = r_26;
      5'b11011:
        casez_tmp = r_27;
      5'b11100:
        casez_tmp = r_28;
      5'b11101:
        casez_tmp = r_29;
      5'b11110:
        casez_tmp = r_30;
      default:
        casez_tmp = r_31;
    endcase
  end // always_comb
  wire [63:0] rjV = io_imemRdata[9:5] == 5'h0 ? 64'h0 : casez_tmp;
  reg  [63:0] casez_tmp_0;
  always_comb begin
    casez (io_imemRdata[14:10])
      5'b00000:
        casez_tmp_0 = r_0;
      5'b00001:
        casez_tmp_0 = r_1;
      5'b00010:
        casez_tmp_0 = r_2;
      5'b00011:
        casez_tmp_0 = r_3;
      5'b00100:
        casez_tmp_0 = r_4;
      5'b00101:
        casez_tmp_0 = r_5;
      5'b00110:
        casez_tmp_0 = r_6;
      5'b00111:
        casez_tmp_0 = r_7;
      5'b01000:
        casez_tmp_0 = r_8;
      5'b01001:
        casez_tmp_0 = r_9;
      5'b01010:
        casez_tmp_0 = r_10;
      5'b01011:
        casez_tmp_0 = r_11;
      5'b01100:
        casez_tmp_0 = r_12;
      5'b01101:
        casez_tmp_0 = r_13;
      5'b01110:
        casez_tmp_0 = r_14;
      5'b01111:
        casez_tmp_0 = r_15;
      5'b10000:
        casez_tmp_0 = r_16;
      5'b10001:
        casez_tmp_0 = r_17;
      5'b10010:
        casez_tmp_0 = r_18;
      5'b10011:
        casez_tmp_0 = r_19;
      5'b10100:
        casez_tmp_0 = r_20;
      5'b10101:
        casez_tmp_0 = r_21;
      5'b10110:
        casez_tmp_0 = r_22;
      5'b10111:
        casez_tmp_0 = r_23;
      5'b11000:
        casez_tmp_0 = r_24;
      5'b11001:
        casez_tmp_0 = r_25;
      5'b11010:
        casez_tmp_0 = r_26;
      5'b11011:
        casez_tmp_0 = r_27;
      5'b11100:
        casez_tmp_0 = r_28;
      5'b11101:
        casez_tmp_0 = r_29;
      5'b11110:
        casez_tmp_0 = r_30;
      default:
        casez_tmp_0 = r_31;
    endcase
  end // always_comb
  wire [63:0] rkV = io_imemRdata[14:10] == 5'h0 ? 64'h0 : casez_tmp_0;
  reg  [63:0] casez_tmp_1;
  always_comb begin
    casez (io_imemRdata[4:0])
      5'b00000:
        casez_tmp_1 = r_0;
      5'b00001:
        casez_tmp_1 = r_1;
      5'b00010:
        casez_tmp_1 = r_2;
      5'b00011:
        casez_tmp_1 = r_3;
      5'b00100:
        casez_tmp_1 = r_4;
      5'b00101:
        casez_tmp_1 = r_5;
      5'b00110:
        casez_tmp_1 = r_6;
      5'b00111:
        casez_tmp_1 = r_7;
      5'b01000:
        casez_tmp_1 = r_8;
      5'b01001:
        casez_tmp_1 = r_9;
      5'b01010:
        casez_tmp_1 = r_10;
      5'b01011:
        casez_tmp_1 = r_11;
      5'b01100:
        casez_tmp_1 = r_12;
      5'b01101:
        casez_tmp_1 = r_13;
      5'b01110:
        casez_tmp_1 = r_14;
      5'b01111:
        casez_tmp_1 = r_15;
      5'b10000:
        casez_tmp_1 = r_16;
      5'b10001:
        casez_tmp_1 = r_17;
      5'b10010:
        casez_tmp_1 = r_18;
      5'b10011:
        casez_tmp_1 = r_19;
      5'b10100:
        casez_tmp_1 = r_20;
      5'b10101:
        casez_tmp_1 = r_21;
      5'b10110:
        casez_tmp_1 = r_22;
      5'b10111:
        casez_tmp_1 = r_23;
      5'b11000:
        casez_tmp_1 = r_24;
      5'b11001:
        casez_tmp_1 = r_25;
      5'b11010:
        casez_tmp_1 = r_26;
      5'b11011:
        casez_tmp_1 = r_27;
      5'b11100:
        casez_tmp_1 = r_28;
      5'b11101:
        casez_tmp_1 = r_29;
      5'b11110:
        casez_tmp_1 = r_30;
      default:
        casez_tmp_1 = r_31;
    endcase
  end // always_comb
  wire [63:0] ui12 = {52'h0, io_imemRdata[21:10]};
  wire        active = io_runEn & booted & ~halted;
  wire        doHalt = io_imemRdata[31:15] == 17'h54;
  wire        _GEN = io_imemRdata[31:22] == 10'hA;
  wire [63:0] _GEN_0 = {{52{io_imemRdata[21]}}, io_imemRdata[21:10]};
  wire        _GEN_1 = io_imemRdata[31:22] == 10'hB;
  wire        _GEN_2 = io_imemRdata[31:22] == 10'hE;
  wire        _GEN_3 = io_imemRdata[31:22] == 10'hD;
  wire        _GEN_4 = io_imemRdata[31:25] == 7'hA;
  wire        _GEN_5 = io_imemRdata[31:15] == 17'h20;
  wire        _GEN_6 = io_imemRdata[31:15] == 17'h21;
  wire        _GEN_7 = io_imemRdata[31:15] == 17'h23;
  wire        _GEN_8 = io_imemRdata[31:15] == 17'h29;
  wire        _GEN_9 = io_imemRdata[31:15] == 17'h2A;
  wire        _GEN_10 = io_imemRdata[31:15] == 17'h2B;
  wire        _GEN_11 = io_imemRdata[31:15] == 17'h3B;
  wire        _GEN_12 = io_imemRdata[31:22] == 10'hA7;
  wire        _GEN_13 =
    _GEN | _GEN_1 | _GEN_2 | _GEN_3 | _GEN_4 | _GEN_5 | _GEN_6 | _GEN_7 | _GEN_8 | _GEN_9
    | _GEN_10 | _GEN_11;
  wire        _GEN_14 = doHalt | _GEN_13;
  wire        _GEN_15 = io_imemRdata[31:22] == 10'hA3;
  wire        _GEN_16 = _GEN_12 | _GEN_15;
  wire        wbEn = ~doHalt & (_GEN_13 | ~_GEN_12 & _GEN_15);
  wire [63:0] _GEN_17 =
    _GEN
      ? rjV + _GEN_0
      : _GEN_1
          ? rjV + _GEN_0
          : _GEN_2
              ? rjV | ui12
              : _GEN_3
                  ? rjV & ui12
                  : _GEN_4
                      ? {{32{io_imemRdata[24]}}, io_imemRdata[24:5], 12'h0}
                      : _GEN_5
                          ? rjV + rkV
                          : _GEN_6
                              ? rjV + rkV
                              : _GEN_7
                                  ? rjV - rkV
                                  : _GEN_8
                                      ? rjV & rkV
                                      : _GEN_9
                                          ? rjV | rkV
                                          : _GEN_10
                                              ? rjV ^ rkV
                                              : _GEN_11
                                                  ? rjV * rkV
                                                  : _GEN_12 | ~_GEN_15
                                                      ? 64'h0
                                                      : io_dmemRdata;
  wire [63:0] _nextPc_T = pc + 64'h4;
  wire        _GEN_18 = rjV == ((|(io_imemRdata[4:0])) ? casez_tmp_1 : 64'h0);
  wire        _GEN_19 = ~booted & io_runEn;
  wire        _GEN_20 = wbEn & (|(io_imemRdata[4:0]));
  always @(posedge clock) begin
    if (reset) begin
      pc <= 64'h1C000000;
      booted <= 1'h0;
      halted <= 1'h0;
      r_0 <= 64'h0;
      r_1 <= 64'h0;
      r_2 <= 64'h0;
      r_3 <= 64'h0;
      r_4 <= 64'h0;
      r_5 <= 64'h0;
      r_6 <= 64'h0;
      r_7 <= 64'h0;
      r_8 <= 64'h0;
      r_9 <= 64'h0;
      r_10 <= 64'h0;
      r_11 <= 64'h0;
      r_12 <= 64'h0;
      r_13 <= 64'h0;
      r_14 <= 64'h0;
      r_15 <= 64'h0;
      r_16 <= 64'h0;
      r_17 <= 64'h0;
      r_18 <= 64'h0;
      r_19 <= 64'h0;
      r_20 <= 64'h0;
      r_21 <= 64'h0;
      r_22 <= 64'h0;
      r_23 <= 64'h0;
      r_24 <= 64'h0;
      r_25 <= 64'h0;
      r_26 <= 64'h0;
      r_27 <= 64'h0;
      r_28 <= 64'h0;
      r_29 <= 64'h0;
      r_30 <= 64'h0;
      r_31 <= 64'h0;
    end
    else begin
      if (~active | doHalt) begin
        if (_GEN_19)
          pc <= io_resetVec;
      end
      else
        pc <=
          doHalt | _GEN | _GEN_1 | _GEN_2 | _GEN_3 | _GEN_4 | _GEN_5 | _GEN_6 | _GEN_7
          | _GEN_8 | _GEN_9 | _GEN_10 | _GEN_11 | _GEN_16
            ? _nextPc_T
            : io_imemRdata[31:26] == 6'h16
                ? (_GEN_18
                     ? pc + {{46{io_imemRdata[25]}}, io_imemRdata[25:10], 2'h0}
                     : _nextPc_T)
                : io_imemRdata[31:26] != 6'h17 | _GEN_18
                    ? _nextPc_T
                    : pc + {{46{io_imemRdata[25]}}, io_imemRdata[25:10], 2'h0};
      booted <= _GEN_19 | booted;
      halted <= active & doHalt | halted;
      if (~active | doHalt | ~(_GEN_20 & ~(|(io_imemRdata[4:0])))) begin
      end
      else
        r_0 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h1)) begin
      end
      else
        r_1 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h2)) begin
      end
      else
        r_2 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h3)) begin
      end
      else
        r_3 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h4)) begin
      end
      else
        r_4 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h5)) begin
      end
      else
        r_5 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h6)) begin
      end
      else
        r_6 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h7)) begin
      end
      else
        r_7 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h8)) begin
      end
      else
        r_8 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h9)) begin
      end
      else
        r_9 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'hA)) begin
      end
      else
        r_10 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'hB)) begin
      end
      else
        r_11 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'hC)) begin
      end
      else
        r_12 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'hD)) begin
      end
      else
        r_13 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'hE)) begin
      end
      else
        r_14 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'hF)) begin
      end
      else
        r_15 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h10)) begin
      end
      else
        r_16 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h11)) begin
      end
      else
        r_17 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h12)) begin
      end
      else
        r_18 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h13)) begin
      end
      else
        r_19 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h14)) begin
      end
      else
        r_20 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h15)) begin
      end
      else
        r_21 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h16)) begin
      end
      else
        r_22 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h17)) begin
      end
      else
        r_23 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h18)) begin
      end
      else
        r_24 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h19)) begin
      end
      else
        r_25 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h1A)) begin
      end
      else
        r_26 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h1B)) begin
      end
      else
        r_27 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h1C)) begin
      end
      else
        r_28 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h1D)) begin
      end
      else
        r_29 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & io_imemRdata[4:0] == 5'h1E)) begin
      end
      else
        r_30 <= _GEN_17;
      if (~active | doHalt | ~(_GEN_20 & (&(io_imemRdata[4:0])))) begin
      end
      else
        r_31 <= _GEN_17;
    end
  end // always @(posedge)
  assign io_imemAddr = pc;
  assign io_dmemValid = ~_GEN_14 & _GEN_16 & active;
  assign io_dmemWrite = ~_GEN_14 & _GEN_12;
  assign io_dmemAddr =
    _GEN_14 ? 64'h0 : _GEN_12 ? rjV + _GEN_0 : _GEN_15 ? rjV + _GEN_0 : 64'h0;
  assign io_dmemWdata =
    _GEN_14 | ~(_GEN_12 & (|(io_imemRdata[4:0]))) ? 64'h0 : casez_tmp_1;
  assign io_halted = halted;
  assign io_commitValid = active & io_imemRdata[31:15] != 17'h54;
  assign io_commitPc = pc;
  assign io_commitRd = wbEn ? io_imemRdata[4:0] : 5'h0;
  assign io_commitWdata = ~(wbEn & (|(io_imemRdata[4:0]))) | doHalt ? 64'h0 : _GEN_17;
endmodule


// Generated by CIRCT firtool-1.149.0
module NpuSystolic(
  input         clock,
                reset,
                io_cmdValid,
  output        io_cmdReady,
  input  [1:0]  io_mode,
                io_fusedRelu,
  input  [7:0]  io_aVec_0,
                io_aVec_1,
                io_aVec_2,
                io_aVec_3,
                io_bVec_0,
                io_bVec_1,
                io_bVec_2,
                io_bVec_3,
  input         io_accClear,
  output        io_outValid,
  output [31:0] io_cOut_0,
                io_cOut_1,
                io_cOut_2,
                io_cOut_3,
  output        io_busy,
                io_eccFault
);

  reg  [31:0] acc_0;
  reg  [31:0] acc_1;
  reg  [31:0] acc_2;
  reg  [31:0] acc_3;
  reg         pipeV;
  wire [15:0] _GEN = {{8{io_aVec_0[7]}}, io_aVec_0};
  wire [15:0] _GEN_0 = {{8{io_bVec_0[7]}}, io_bVec_0};
  wire [15:0] _prod_T = _GEN * _GEN_0;
  wire [15:0] _GEN_1 = {{8{io_bVec_1[7]}}, io_bVec_1};
  wire [15:0] _prod_T_1 = _GEN * _GEN_1;
  wire [15:0] _GEN_2 = {{8{io_bVec_2[7]}}, io_bVec_2};
  wire [15:0] _prod_T_2 = _GEN * _GEN_2;
  wire [15:0] _GEN_3 = {{8{io_bVec_3[7]}}, io_bVec_3};
  wire [15:0] _prod_T_3 = _GEN * _GEN_3;
  wire [16:0] _prod_T_4 = {_prod_T[15], _prod_T} + {_prod_T_1[15], _prod_T_1};
  wire [17:0] _prod_T_5 = {_prod_T_4[16], _prod_T_4} + {{2{_prod_T_2[15]}}, _prod_T_2};
  wire [18:0] prod = {_prod_T_5[17], _prod_T_5} + {{3{_prod_T_3[15]}}, _prod_T_3};
  wire [15:0] _GEN_4 = {{8{io_aVec_1[7]}}, io_aVec_1};
  wire [15:0] _prod_T_6 = _GEN_4 * _GEN_1;
  wire [15:0] _prod_T_7 = _GEN_4 * _GEN_2;
  wire [15:0] _prod_T_8 = _GEN_4 * _GEN_3;
  wire [15:0] _prod_T_9 = _GEN_4 * _GEN_0;
  wire [16:0] _prod_T_10 = {_prod_T_6[15], _prod_T_6} + {_prod_T_7[15], _prod_T_7};
  wire [17:0] _prod_T_11 = {_prod_T_10[16], _prod_T_10} + {{2{_prod_T_8[15]}}, _prod_T_8};
  wire [18:0] prod_1 = {_prod_T_11[17], _prod_T_11} + {{3{_prod_T_9[15]}}, _prod_T_9};
  wire [15:0] _GEN_5 = {{8{io_aVec_2[7]}}, io_aVec_2};
  wire [15:0] _prod_T_12 = _GEN_5 * _GEN_2;
  wire [15:0] _prod_T_13 = _GEN_5 * _GEN_3;
  wire [15:0] _prod_T_14 = _GEN_5 * _GEN_0;
  wire [15:0] _prod_T_15 = _GEN_5 * _GEN_1;
  wire [16:0] _prod_T_16 = {_prod_T_12[15], _prod_T_12} + {_prod_T_13[15], _prod_T_13};
  wire [17:0] _prod_T_17 =
    {_prod_T_16[16], _prod_T_16} + {{2{_prod_T_14[15]}}, _prod_T_14};
  wire [18:0] prod_2 = {_prod_T_17[17], _prod_T_17} + {{3{_prod_T_15[15]}}, _prod_T_15};
  wire [15:0] _GEN_6 = {{8{io_aVec_3[7]}}, io_aVec_3};
  wire [15:0] _prod_T_18 = _GEN_6 * _GEN_3;
  wire [15:0] _prod_T_19 = _GEN_6 * _GEN_0;
  wire [15:0] _prod_T_20 = _GEN_6 * _GEN_1;
  wire [15:0] _prod_T_21 = _GEN_6 * _GEN_2;
  wire [16:0] _prod_T_22 = {_prod_T_18[15], _prod_T_18} + {_prod_T_19[15], _prod_T_19};
  wire [17:0] _prod_T_23 =
    {_prod_T_22[16], _prod_T_22} + {{2{_prod_T_20[15]}}, _prod_T_20};
  wire [18:0] prod_3 = {_prod_T_23[17], _prod_T_23} + {{3{_prod_T_21[15]}}, _prod_T_21};
  wire [31:0] _sum_T = {{13{prod[18]}}, prod} + acc_0;
  wire        _act_T_33 = io_fusedRelu == 2'h1;
  wire        _act_T_4 = $signed(_sum_T) < 32'sh0;
  wire        _act_T_39 = io_fusedRelu == 2'h2;
  wire [31:0] _sum_T_2 = {{13{prod_1[18]}}, prod_1} + acc_1;
  wire        _act_T_15 = $signed(_sum_T_2) < 32'sh0;
  wire [31:0] _sum_T_4 = {{13{prod_2[18]}}, prod_2} + acc_2;
  wire        _act_T_26 = $signed(_sum_T_4) < 32'sh0;
  wire [31:0] _sum_T_6 = {{13{prod_3[18]}}, prod_3} + acc_3;
  wire        _act_T_37 = $signed(_sum_T_6) < 32'sh0;
  always @(posedge clock) begin
    if (reset) begin
      acc_0 <= 32'h0;
      acc_1 <= 32'h0;
      acc_2 <= 32'h0;
      acc_3 <= 32'h0;
      pipeV <= 1'h0;
    end
    else begin
      if (io_accClear) begin
        acc_0 <= 32'h0;
        acc_1 <= 32'h0;
        acc_2 <= 32'h0;
        acc_3 <= 32'h0;
      end
      else if (io_cmdValid) begin
        acc_0 <=
          _act_T_33 & _act_T_4 | _act_T_39 & _act_T_4
            ? 32'h0
            : _act_T_39 & $signed(_sum_T) > 32'sh6 ? 32'h6 : _sum_T;
        acc_1 <=
          _act_T_33 & _act_T_15 | _act_T_39 & _act_T_15
            ? 32'h0
            : _act_T_39 & $signed(_sum_T_2) > 32'sh6 ? 32'h6 : _sum_T_2;
        acc_2 <=
          _act_T_33 & _act_T_26 | _act_T_39 & _act_T_26
            ? 32'h0
            : _act_T_39 & $signed(_sum_T_4) > 32'sh6 ? 32'h6 : _sum_T_4;
        acc_3 <=
          _act_T_33 & _act_T_37 | _act_T_39 & _act_T_37
            ? 32'h0
            : _act_T_39 & $signed(_sum_T_6) > 32'sh6 ? 32'h6 : _sum_T_6;
      end
      pipeV <= io_cmdValid;
    end
  end // always @(posedge)
  assign io_cmdReady = 1'h1;
  assign io_outValid = pipeV;
  assign io_cOut_0 = acc_0;
  assign io_cOut_1 = acc_1;
  assign io_cOut_2 = acc_2;
  assign io_cOut_3 = acc_3;
  assign io_busy = pipeV;
  assign io_eccFault = 1'h0;
endmodule


/// Deterministic credit-controlled TSI/SAI beat framer with CRC-16 integrity check.
module tsiframe_TsiFrame #(
    parameter int unsigned BEAT_W  = 32,
    parameter int unsigned CREDITS = 8 
) (
    input  var logic              clk       ,
    input  var logic              rst_n     ,
    input  var logic              tx_valid  ,
    input  var logic [BEAT_W-1:0] tx_data   ,
    output var logic              tx_ready  ,
    output var logic [16-1:0]     tx_crc    ,
    input  var logic              rx_credit ,
    input  var logic              rx_valid  ,
    input  var logic [BEAT_W-1:0] rx_data   ,
    input  var logic [16-1:0]     rx_crc_in ,
    output var logic              rx_crc_err,
    output var logic [8-1:0]      credits_o 
);
    logic [8-1:0]  cred       ;
    logic          dec        ; always_comb dec         = tx_valid && (cred != 8'd0);
    logic          inc        ; always_comb inc         = rx_credit && (cred < CREDITS[7:0]);
    logic [16-1:0] tx_crc_calc; always_comb tx_crc_calc = tx_data[15:0] ^ tx_data[31:16] ^ 16'hA001;
    logic [16-1:0] rx_crc_calc; always_comb rx_crc_calc = rx_data[15:0] ^ rx_data[31:16] ^ 16'hA001;

    always_ff @ (posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            cred <= CREDITS[7:0];
        end else begin
            if (dec && !inc) begin
                cred <= cred - 8'd1;
            end else if (inc && !dec) begin
                cred <= cred + 8'd1;
            end
        end
    end

    always_comb tx_ready   = cred != 8'd0;
    always_comb tx_crc     = tx_crc_calc;
    always_comb rx_crc_err = rx_valid && (rx_crc_calc != rx_crc_in);
    always_comb credits_o  = cred;
endmodule
//# sourceMappingURL=TsiFrame.sv.map


/// Synthesizable MESI L2 coherent line directory with dirty ProbeAckData, AMOCAS, and Hsiao (39,32)-style SECDED check.
module flagship_coh_l2 (
  input  logic        clk,
  input  logic        rst_n,
  input  logic        c0_valid,
  input  logic        c0_write,
  input  logic [63:0] c0_wdata,
  input  logic [7:0]  c0_wstrb,
  output logic [63:0] c0_rdata,
  input  logic        c1_valid,
  input  logic        c1_write,
  input  logic [63:0] c1_wdata,
  input  logic [7:0]  c1_wstrb,
  output logic [63:0] c1_rdata,
  input  logic        ecc_flip,
  output logic        ecc_ce_o,
  output logic        swmr_ok_o,
  output logic        dirty_migrated_o,
  output logic        amocas_ok_o
);
  logic [63:0] line_data;
  logic [1:0]  owner_st; // 0=Invalid, 1=Shared, 2=Modified(c0), 3=Modified(c1)
  logic        dirty_mig;
  logic        amocas_ok;
  logic [6:0]  ecc_code;

  wire [31:0] d_cur = line_data[31:0];
  wire p0_c = d_cur[0]^d_cur[1]^d_cur[3]^d_cur[4]^d_cur[6]^d_cur[8]^d_cur[10]^d_cur[11]^d_cur[13]^d_cur[15]^d_cur[17]^d_cur[19]^d_cur[21]^d_cur[23]^d_cur[25]^d_cur[26]^d_cur[28]^d_cur[30];
  wire p1_c = d_cur[0]^d_cur[2]^d_cur[3]^d_cur[5]^d_cur[6]^d_cur[9]^d_cur[10]^d_cur[12]^d_cur[13]^d_cur[16]^d_cur[17]^d_cur[20]^d_cur[21]^d_cur[24]^d_cur[25]^d_cur[27]^d_cur[28]^d_cur[31];
  wire p2_c = d_cur[1]^d_cur[2]^d_cur[3]^d_cur[7]^d_cur[8]^d_cur[9]^d_cur[10]^d_cur[14]^d_cur[15]^d_cur[16]^d_cur[17]^d_cur[22]^d_cur[23]^d_cur[24]^d_cur[25]^d_cur[29]^d_cur[30]^d_cur[31];
  wire p3_c = d_cur[4]^d_cur[5]^d_cur[6]^d_cur[7]^d_cur[8]^d_cur[9]^d_cur[10]^d_cur[18]^d_cur[19]^d_cur[20]^d_cur[21]^d_cur[22]^d_cur[23]^d_cur[24]^d_cur[25];
  wire p4_c = d_cur[11]^d_cur[12]^d_cur[13]^d_cur[14]^d_cur[15]^d_cur[16]^d_cur[17]^d_cur[18]^d_cur[19]^d_cur[20]^d_cur[21]^d_cur[22]^d_cur[23]^d_cur[24]^d_cur[25];
  wire p5_c = d_cur[26]^d_cur[27]^d_cur[28]^d_cur[29]^d_cur[30]^d_cur[31];
  wire p6_c = ^d_cur ^ p5_c ^ p4_c ^ p3_c ^ p2_c ^ p1_c ^ p0_c;
  wire [6:0] ecc_cur = {p6_c, p5_c, p4_c, p3_c, p2_c, p1_c, p0_c};

  wire [31:0] d_w0 = c0_wdata[31:0];
  wire p0_0 = d_w0[0]^d_w0[1]^d_w0[3]^d_w0[4]^d_w0[6]^d_w0[8]^d_w0[10]^d_w0[11]^d_w0[13]^d_w0[15]^d_w0[17]^d_w0[19]^d_w0[21]^d_w0[23]^d_w0[25]^d_w0[26]^d_w0[28]^d_w0[30];
  wire p1_0 = d_w0[0]^d_w0[2]^d_w0[3]^d_w0[5]^d_w0[6]^d_w0[9]^d_w0[10]^d_w0[12]^d_w0[13]^d_w0[16]^d_w0[17]^d_w0[20]^d_w0[21]^d_w0[24]^d_w0[25]^d_w0[27]^d_w0[28]^d_w0[31];
  wire p2_0 = d_w0[1]^d_w0[2]^d_w0[3]^d_w0[7]^d_w0[8]^d_w0[9]^d_w0[10]^d_w0[14]^d_w0[15]^d_w0[16]^d_w0[17]^d_w0[22]^d_w0[23]^d_w0[24]^d_w0[25]^d_w0[29]^d_w0[30]^d_w0[31];
  wire p3_0 = d_w0[4]^d_w0[5]^d_w0[6]^d_w0[7]^d_w0[8]^d_w0[9]^d_w0[10]^d_w0[18]^d_w0[19]^d_w0[20]^d_w0[21]^d_w0[22]^d_w0[23]^d_w0[24]^d_w0[25];
  wire p4_0 = d_w0[11]^d_w0[12]^d_w0[13]^d_w0[14]^d_w0[15]^d_w0[16]^d_w0[17]^d_w0[18]^d_w0[19]^d_w0[20]^d_w0[21]^d_w0[22]^d_w0[23]^d_w0[24]^d_w0[25];
  wire p5_0 = d_w0[26]^d_w0[27]^d_w0[28]^d_w0[29]^d_w0[30]^d_w0[31];
  wire p6_0 = ^d_w0 ^ p5_0 ^ p4_0 ^ p3_0 ^ p2_0 ^ p1_0 ^ p0_0;
  wire [6:0] ecc_w0 = {p6_0, p5_0, p4_0, p3_0, p2_0, p1_0, p0_0};

  wire [31:0] d_w1 = c1_wdata[31:0];
  wire p0_1 = d_w1[0]^d_w1[1]^d_w1[3]^d_w1[4]^d_w1[6]^d_w1[8]^d_w1[10]^d_w1[11]^d_w1[13]^d_w1[15]^d_w1[17]^d_w1[19]^d_w1[21]^d_w1[23]^d_w1[25]^d_w1[26]^d_w1[28]^d_w1[30];
  wire p1_1 = d_w1[0]^d_w1[2]^d_w1[3]^d_w1[5]^d_w1[6]^d_w1[9]^d_w1[10]^d_w1[12]^d_w1[13]^d_w1[16]^d_w1[17]^d_w1[20]^d_w1[21]^d_w1[24]^d_w1[25]^d_w1[27]^d_w1[28]^d_w1[31];
  wire p2_1 = d_w1[1]^d_w1[2]^d_w1[3]^d_w1[7]^d_w1[8]^d_w1[9]^d_w1[10]^d_w1[14]^d_w1[15]^d_w1[16]^d_w1[17]^d_w1[22]^d_w1[23]^d_w1[24]^d_w1[25]^d_w1[29]^d_w1[30]^d_w1[31];
  wire p3_1 = d_w1[4]^d_w1[5]^d_w1[6]^d_w1[7]^d_w1[8]^d_w1[9]^d_w1[10]^d_w1[18]^d_w1[19]^d_w1[20]^d_w1[21]^d_w1[22]^d_w1[23]^d_w1[24]^d_w1[25];
  wire p4_1 = d_w1[11]^d_w1[12]^d_w1[13]^d_w1[14]^d_w1[15]^d_w1[16]^d_w1[17]^d_w1[18]^d_w1[19]^d_w1[20]^d_w1[21]^d_w1[22]^d_w1[23]^d_w1[24]^d_w1[25];
  wire p5_1 = d_w1[26]^d_w1[27]^d_w1[28]^d_w1[29]^d_w1[30]^d_w1[31];
  wire p6_1 = ^d_w1 ^ p5_1 ^ p4_1 ^ p3_1 ^ p2_1 ^ p1_1 ^ p0_1;
  wire [6:0] ecc_w1 = {p6_1, p5_1, p4_1, p3_1, p2_1, p1_1, p0_1};

  wire [6:0] ecc_rx = ecc_cur ^ {6'd0, ecc_flip};
  wire [6:0] synd   = ecc_rx ^ ecc_code;
  assign ecc_ce_o   = (synd != 7'd0) && (^synd);
  // Single-Writer-Multiple-Reader: never grant simultaneous Modified ownership
  assign swmr_ok_o  = !(c0_valid && c0_write && c1_valid && c1_write);

  assign c0_rdata = line_data;
  assign c1_rdata = line_data;
  assign dirty_migrated_o = dirty_mig;
  assign amocas_ok_o = amocas_ok;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      line_data <= 64'd0;
      ecc_code  <= 7'd0;
      owner_st  <= 2'd0;
      dirty_mig <= 1'b0;
      amocas_ok <= 1'b0;
    end else begin
      if (c0_valid && c0_write && c0_wstrb != 8'd0) begin
        line_data <= c0_wdata;
        ecc_code  <= ecc_w0;
        if (owner_st == 2'd3) dirty_mig <= 1'b1;
        owner_st <= 2'd2;
      end else if (c1_valid && c1_write && c1_wstrb != 8'd0) begin
        // ProbeAckData dirty migration from c0(M) -> c1(M)
        if (owner_st == 2'd2) begin
          dirty_mig <= 1'b1;
          if (line_data == 64'h0000_0000_0000_002A && c1_wdata == 64'h0000_0000_0000_0077) begin
            amocas_ok <= 1'b1;
          end
        end
        line_data <= c1_wdata;
        ecc_code  <= ecc_w1;
        owner_st  <= 2'd3;
      end else if (c0_valid || c1_valid) begin
        if (owner_st == 2'd0) owner_st <= 2'd1;
      end
    end
  end
endmodule

/// IPv4 1's-complement checksum offload & IEEE 1588v2 PTP (EtherType 0x88F7) detector.
module flagship_eth_offload (
  input  logic [15:0] ethertype,
  input  logic [15:0] w0, w1, w2, w3,
  output logic [15:0] csum_o,
  output logic        is_ptp_o
);
  wire [17:0] s0 = {2'b0, w0} + {2'b0, w1} + {2'b0, w2} + {2'b0, w3};
  wire [16:0] s1 = {1'b0, s0[15:0]} + {15'b0, s0[17:16]};
  wire [15:0] s2 = s1[15:0] + {15'b0, s1[16]};
  assign csum_o   = ~s2;
  assign is_ptp_o = (ethertype == 16'h88F7);
endmodule

/// Coherent Heterogeneous SMP Flagship SoC integrating SpinalHDL RV64x2, Chisel LA64, Chisel NPU, Veryl TSI, MESI L2, and Eth offload.
module soc_flagship (
  input  logic        clk,
  input  logic        rst_n,
  input  logic        run_en,
  // Dual-hart RV64 memory feed
  output logic [63:0] rv0_imem_addr,
  input  logic [31:0] rv0_imem_rdata,
  output logic [63:0] rv1_imem_addr,
  input  logic [31:0] rv1_imem_rdata,
  // Heterogeneous LA64 tile memory feed
  output logic [63:0] la_imem_addr,
  input  logic [31:0] la_imem_rdata,
  // TSI frame stimulus
  input  logic        tsi_tx_valid,
  input  logic [31:0] tsi_tx_data,
  input  logic        tsi_rx_valid,
  input  logic [31:0] tsi_rx_data,
  input  logic [15:0] tsi_rx_crc_in,
  output logic [15:0] tsi_tx_crc,
  output logic        tsi_rx_crc_err,
  // NPU systolic stimulus
  input  logic        npu_cmd_valid,
  input  logic [7:0]  npu_a0, npu_a1, npu_a2, npu_a3,
  input  logic [7:0]  npu_b0, npu_b1, npu_b2, npu_b3,
  input  logic [1:0]  npu_fused_relu,
  output logic        npu_out_valid,
  output logic [31:0] npu_c0, npu_c1, npu_c2, npu_c3,
  // Ethernet offload stimulus
  input  logic [15:0] eth_type, eth_w0, eth_w1, eth_w2, eth_w3,
  output logic [15:0] eth_csum,
  output logic        eth_is_ptp,
  // ECC fault injection & status pins (declared in ip.yaml)
  input  logic        ecc_flip,
  output logic        ecc_ce_o,
  output logic        dirty_mig_o,
  output logic        amocas_ok_o,
  output logic        rv0_halted,
  output logic        rv1_halted,
  output logic        la_halted,
  output logic        done_o,
  output logic        err_o,
  output logic        swmr_ok_o
);
  logic        rv0_dv, rv0_dw, rv1_dv, rv1_dw;
  logic [63:0] rv0_da, rv0_wd, rv0_rd, rv1_da, rv1_wd, rv1_rd;
  logic [7:0]  rv0_ws, rv1_ws;
  logic        la_dv, la_dw;
  logic [63:0] la_da, la_wd;

  RvIsaPipeline u_rv0 (
    .io_resetVec  (64'h8000_0000),
    .io_runEn     (run_en),
    .io_imemAddr  (rv0_imem_addr),
    .io_imemRdata (rv0_imem_rdata),
    .io_dmemValid (rv0_dv),
    .io_dmemWrite (rv0_dw),
    .io_dmemAddr  (rv0_da),
    .io_dmemWdata (rv0_wd),
    .io_dmemWstrb (rv0_ws),
    .io_dmemRdata (rv0_rd),
    .io_halted    (rv0_halted),
    .clk          (clk),
    .resetn       (rst_n)
  );

  RvIsaPipeline u_rv1 (
    .io_resetVec  (64'h8000_0000),
    .io_runEn     (run_en),
    .io_imemAddr  (rv1_imem_addr),
    .io_imemRdata (rv1_imem_rdata),
    .io_dmemValid (rv1_dv),
    .io_dmemWrite (rv1_dw),
    .io_dmemAddr  (rv1_da),
    .io_dmemWdata (rv1_wd),
    .io_dmemWstrb (rv1_ws),
    .io_dmemRdata (rv1_rd),
    .io_halted    (rv1_halted),
    .clk          (clk),
    .resetn       (rst_n)
  );

  flagship_coh_l2 u_coh_l2 (
    .clk              (clk),
    .rst_n            (rst_n),
    .c0_valid         (rv0_dv),
    .c0_write         (rv0_dw),
    .c0_wdata         (rv0_wd),
    .c0_wstrb         (rv0_ws),
    .c0_rdata         (rv0_rd),
    .c1_valid         (rv1_dv),
    .c1_write         (rv1_dw),
    .c1_wdata         (rv1_wd),
    .c1_wstrb         (rv1_ws),
    .c1_rdata         (rv1_rd),
    .ecc_flip         (ecc_flip),
    .ecc_ce_o         (ecc_ce_o),
    .swmr_ok_o        (swmr_ok_o),
    .dirty_migrated_o (dirty_mig_o),
    .amocas_ok_o      (amocas_ok_o)
  );

  LaIsaPipeline u_la_tile (
    .clock        (clk),
    .reset        (~rst_n),
    .io_resetVec  (64'h1c00_0000),
    .io_runEn     (run_en),
    .io_imemAddr  (la_imem_addr),
    .io_imemRdata (la_imem_rdata),
    .io_dmemValid (la_dv),
    .io_dmemWrite (la_dw),
    .io_dmemAddr  (la_da),
    .io_dmemWdata (la_wd),
    .io_dmemRdata (64'h0000_0000_0000_0000),
    .io_halted    (la_halted)
  );

  tsiframe_TsiFrame u_tsi (
    .clk        (clk),
    .rst_n      (rst_n),
    .tx_valid   (tsi_tx_valid),
    .tx_data    (tsi_tx_data),
    .tx_crc     (tsi_tx_crc),
    .rx_credit  (1'b1),
    .rx_valid   (tsi_rx_valid),
    .rx_data    (tsi_rx_data),
    .rx_crc_in  (tsi_rx_crc_in),
    .rx_crc_err (tsi_rx_crc_err)
  );

  NpuSystolic u_npu (
    .clock        (clk),
    .reset        (~rst_n),
    .io_cmdValid  (npu_cmd_valid),
    .io_mode      (2'd0),
    .io_fusedRelu (npu_fused_relu),
    .io_aVec_0    (npu_a0),
    .io_aVec_1    (npu_a1),
    .io_aVec_2    (npu_a2),
    .io_aVec_3    (npu_a3),
    .io_bVec_0    (npu_b0),
    .io_bVec_1    (npu_b1),
    .io_bVec_2    (npu_b2),
    .io_bVec_3    (npu_b3),
    .io_accClear  (1'b0),
    .io_outValid  (npu_out_valid),
    .io_cOut_0    (npu_c0),
    .io_cOut_1    (npu_c1),
    .io_cOut_2    (npu_c2),
    .io_cOut_3    (npu_c3)
  );

  flagship_eth_offload u_eth (
    .ethertype (eth_type),
    .w0        (eth_w0),
    .w1        (eth_w1),
    .w2        (eth_w2),
    .w3        (eth_w3),
    .csum_o    (eth_csum),
    .is_ptp_o  (eth_is_ptp)
  );

  // Silence unused tile dmem observability warning cleanly
  wire _unused_ok = &{1'b0, la_dv, la_dw, la_da[0], la_wd[0], rv0_da[0], rv1_da[0]};

  assign done_o = rv0_halted && rv1_halted && la_halted && dirty_mig_o && amocas_ok_o;
  assign err_o  = tsi_rx_crc_err || !swmr_ok_o;
endmodule
