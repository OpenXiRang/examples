# soc_flagship

Coherent heterogeneous SMP flagship SoC integrating generated polyglot RTL modules:

- Dual-hart `RvIsaPipeline` (SpinalHDL 1.15.1) sharing a synthesizable MESI L2 coherent directory with dirty `ProbeAckData` migration, `AMOCAS` lock handoff, and SECDED single-bit error detection.
- Heterogeneous `LaIsaPipeline` (Chisel 7.13.0) executing clean-room LA64 instructions concurrently.
- `NpuSystolic` (Chisel 7.13.0) INT8 4x4 systolic GEMM with fused ReLU6 activation.
- `tsiframe_TsiFrame` (Veryl 0.23.0) credit-controlled CRC-16 beat framer.
- `flagship_eth_offload` 1's-complement checksum and IEEE 1588v2 PTP (`0x88F7`) detector.
