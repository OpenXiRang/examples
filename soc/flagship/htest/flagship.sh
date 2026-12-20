#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
O=$(realpath -m "${1:-build/flagship}")
rm -rf "$O"; mkdir -p "$O"
verilator --cc --exe --build -j 4 -Wno-fatal -Mdir "$O/obj" --top-module soc_flagship rtl/soc_flagship.sv htest/tb_flagship.cpp -o sim_flagship
"$O/obj/sim_flagship" | tee "$O/flagship.log"
grep -q '^FLAGSHIP_COHERENT_SOC_ALL_PASS' "$O/flagship.log"
