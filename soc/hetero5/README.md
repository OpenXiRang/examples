# soc-hetero5

5-ISA Coherent Heterogeneous SMP reference SoC combining all five self-developed OpenXiRang coherent 64-bit tiles (`rvcore` RV64 `mkRvCohTile64`, `aacore` AArch64 `AaCoreTile`, `lacore` LoongArch64 `LaCoreTile`, `mpcore` MIPS64r6 `MpCoreTile`, `xxcore` x86-64 `XxCoreTile`) over the `ipcoh/cohdir` MESI directory L2 hub (`mkCohL2Hub`) and `noc` 2D Mesh fabric.

Verified end-to-end in Verilator by `verify/difftest/run_5isa_coherent_smp.py` (5-ISA dirty ownership token ring, cross-ISA `CohProbe` invalidations and dirty writebacks, native atomic mailbox accumulation, per-cycle `swmrOk` assertion, and snoop-invalidation mutation kill).
