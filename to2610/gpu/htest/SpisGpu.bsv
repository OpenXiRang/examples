package SpisGpu;
import Spis::*;
(* synthesize *)
(* default_clock_osc = "clk", default_reset = "rst_n" *)
module mkSpisGpu(SpisIfc#(32, 32));
  let m <- mkSpis(SpisCfg { mode3: False, burst: True });
  return m;
endmodule
endpackage
