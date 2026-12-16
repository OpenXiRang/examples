// Thin adapter wrapping canonical OpenXiRang/ipserial `spis` (mkSpisGpu)
// to tgpu_soc's single-cycle register/memory bus.
module spi_regs (
  input  wire        clk,
  input  wire        rst_n,
  input  wire        sck,
  input  wire        cs_n,
  input  wire        mosi,
  output wire        miso,
  output wire        miso_oe,
  output wire [31:0] addr,
  output wire [31:0] wdata,
  output wire        we,
  output wire        re,
  input  wire [31:0] rdata,
  input  wire        err
);
  wire        mgr_valid;
  wire [68:0] mgr_req;

  mkSpisGpu u_spis (
    .clk        (clk),
    .rst_n      (rst_n),
    .pins_sck   (sck),
    .pins_cs_n  (cs_n),
    .pins_mosi  (mosi),
    .pins_miso  (miso),
    .pins_miso_oe(miso_oe),
    .mgr_valid  (mgr_valid),
    .mgr_req    (mgr_req),
    .mgr_ready_r(1'b1),
    .mgr_resp_v (mgr_valid),
    .mgr_resp_x ({rdata, err})
  );

  assign addr  = mgr_req[68:37];
  assign we    = mgr_valid && mgr_req[36];
  assign re    = mgr_valid && !mgr_req[36];
  assign wdata = mgr_req[35:4];
endmodule
