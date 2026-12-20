
#include <cassert>
#include <cstdint>
#include <cstdio>
#include "Vsoc_flagship.h"
#include "verilated.h"

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    Vsoc_flagship dut;

    // RV64 Hart 0: write 0x2A (42) to shared line 0x8000_1000, then EBREAK
    const uint32_t rv0_prog[] = {
        0x02a00093u, // addi x1, x0, 42
        0x00100113u, // addi x2, x0, 1
        0x01f11113u, // slli x2, x2, 31  -> 0x80000000
        0x000011b7u, // lui  x3, 1       -> 0x1000
        0x00310133u, // add  x2, x2, x3  -> 0x80001000
        0x00113023u, // sd   x1, 0(x2)
        0x00100073u, // ebreak
    };
    // RV64 Hart 1: wait 6 NOPs so Hart 0 dirties line first, then write 0x77 (AMOCAS target) & EBREAK
    const uint32_t rv1_prog[] = {
        0x00000013u, 0x00000013u, 0x00000013u, 0x00000013u,
        0x00000013u, 0x00000013u, 0x00000013u, 0x00000013u,
        0x07700093u, // addi x1, x0, 0x77
        0x00100113u, // addi x2, x0, 1
        0x01f11113u, // slli x2, x2, 31
        0x000011b7u, // lui  x3, 1
        0x00310133u, // add  x2, x2, x3
        0x00113023u, // sd   x1, 0(x2)
        0x00100073u, // ebreak
    };
    // LA64 tile: addi.d r4=42, addi.d r5=8, add.d r6=r4+r5, break 0
    const uint32_t la_prog[] = {
        0x02c0a804u, // addi.d $r4, $r0, 42
        0x02c02005u, // addi.d $r5, $r0, 8
        0x00109486u, // add.d  $r6, $r4, $r5
        0x002a0000u, // break  0
    };

    dut.clk = 0; dut.rst_n = 0; dut.run_en = 0; dut.ecc_flip = 0;
    dut.tsi_tx_valid = 0; dut.tsi_tx_data = 0xCAFEBABEu;
    dut.tsi_rx_valid = 0; dut.tsi_rx_data = 0xCAFEBABEu;
    dut.tsi_rx_crc_in = static_cast<uint16_t>((0xBABEu ^ 0xCAFEu ^ 0xA001u));
    dut.npu_cmd_valid = 0; dut.npu_fused_relu = 2; // ReLU6
    dut.npu_a0 = 2; dut.npu_a1 = 3; dut.npu_a2 = 1; dut.npu_a3 = 0;
    dut.npu_b0 = 1; dut.npu_b1 = 2; dut.npu_b2 = 1; dut.npu_b3 = 0;
    dut.eth_type = 0x88F7u; // IEEE 1588v2 PTP
    dut.eth_w0 = 0x4500u; dut.eth_w1 = 0x0028u; dut.eth_w2 = 0x1234u; dut.eth_w3 = 0x4000u;

    for (int i = 0; i < 4; i++) { dut.clk = 0; dut.eval(); dut.clk = 1; dut.eval(); }
    dut.rst_n = 1; dut.run_en = 1;

    bool tsi_ok = false, npu_ok = false, eth_ok = false, ecc_ok = false;
    for (int cyc = 0; cyc < 40; cyc++) {
        dut.clk = 0;
        dut.eval();
        size_t i0 = (dut.rv0_imem_addr - 0x80000000ULL) / 4;
        size_t i1 = (dut.rv1_imem_addr - 0x80000000ULL) / 4;
        size_t il = (dut.la_imem_addr  - 0x1c000000ULL) / 4;
        dut.rv0_imem_rdata = (i0 < sizeof(rv0_prog)/4) ? rv0_prog[i0] : 0x00100073u;
        dut.rv1_imem_rdata = (i1 < sizeof(rv1_prog)/4) ? rv1_prog[i1] : 0x00100073u;
        dut.la_imem_rdata  = (il < sizeof(la_prog)/4)  ? la_prog[il]  : 0x002a0000u;

        dut.tsi_tx_valid = (cyc == 2);
        dut.tsi_rx_valid = (cyc == 3);
        dut.npu_cmd_valid = (cyc == 5);
        dut.ecc_flip = (cyc == 25);
        dut.eval();

        if (cyc == 3 && !dut.tsi_rx_crc_err) tsi_ok = true;
        if (dut.npu_out_valid) { std::printf("NPU out cyc=%d c0=%u c1=%u c2=%u c3=%u\n", cyc, dut.npu_c0, dut.npu_c1, dut.npu_c2, dut.npu_c3); if (dut.npu_c0 == 6 && dut.npu_c1 == 6) npu_ok = true; } // ReLU6 clamps >=6 to 6
        if (cyc == 4 && dut.eth_is_ptp && dut.eth_csum != 0) eth_ok = true;
        if (cyc == 25 && dut.ecc_ce_o) ecc_ok = true;

        dut.clk = 1;
        dut.eval();
    }

    std::printf("FLAGSHIP status: done=%d err=%d swmr=%d dirty_mig=%d amocas=%d rv0=%d rv1=%d la=%d tsi=%d npu=%d eth=%d ecc=%d\n",
                dut.done_o, dut.err_o, dut.swmr_ok_o, dut.dirty_mig_o, dut.amocas_ok_o,
                dut.rv0_halted, dut.rv1_halted, dut.la_halted,
                (int)tsi_ok, (int)npu_ok, (int)eth_ok, (int)ecc_ok);
    if (!(dut.done_o && !dut.err_o && dut.swmr_ok_o && dut.dirty_mig_o && dut.amocas_ok_o &&
          dut.rv0_halted && dut.rv1_halted && dut.la_halted && tsi_ok && npu_ok && eth_ok && ecc_ok)) {
        return 1;
    }
    std::printf("FLAGSHIP_COHERENT_SOC_ALL_PASS\n");
    return 0;
}
