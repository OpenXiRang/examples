# soc-amp

Heterogeneous big.LITTLE AMP SoC assembled with `xirang`:

- `cpu_big`: `rvcore` with M/A/S-mode/MMU/Zicbom/Sdtrig/PMA + L1 I/D `cache` for Linux
- `cpu_rt`: minimal M-mode RV32I `rvcore` for deterministic RTOS tasks
- Shared `sram`, `uart`, `aclint`, `aplic` (PLIC mode), and `mbox` hardware spinlocks/doorbells

![license](https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0%20OR%20MulanPSL--2.0-blue)
