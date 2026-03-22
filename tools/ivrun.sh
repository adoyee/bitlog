#!/usr/bin/env bash
# ivrun.sh — 快速编译并运行 Verilog 仿真 (Icarus Verilog)
# 用法: ./ivrun.sh <top.v> [extra_sources...] [+define+FOO=1 ...]
set -e

SRC=("$@")
if [[ ${#SRC[@]} -eq 0 ]]; then
  echo "Usage: $0 <top.v> [extra_sources...]"
  exit 1
fi

OUT="${SRC[0]%.v}.vvp"
VCD="${SRC[0]%.v}.vcd"

echo "[ivrun] Compiling: ${SRC[*]}"
iverilog -g2012 -o "$OUT" "${SRC[@]}"

echo "[ivrun] Running: $OUT"
vvp "$OUT"

if [[ -f "$VCD" ]]; then
  echo "[ivrun] Waveform: $VCD  (open with: gtkwave $VCD)"
fi
