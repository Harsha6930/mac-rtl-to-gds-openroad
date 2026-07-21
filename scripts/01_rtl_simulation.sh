#!/bin/bash

# ============================================================
# 01 - RTL Simulation
# ============================================================
#
# This script simulates the 8-bit MAC RTL design using
# Icarus Verilog and generates a VCD waveform for GTKWave.
#
# Project:
#   8-bit MAC RTL-to-GDSII
#
# Tools:
#   Icarus Verilog
#   GTKWave
#
# ============================================================

set -e

# Move to the project root directory
cd "$(dirname "$0")/.."

echo "============================================"
echo "Starting RTL Simulation"
echo "============================================"

# Create simulation output directory
mkdir -p simulation

# Compile the RTL and testbench
iverilog \
    -o simulation/mac_sim \
    rtl/mac_multiplier.v \
    rtl/pipeline_register.v \
    rtl/mac_top.v \
    tb/mac_tb.v

echo "Compilation completed successfully."

# Run the simulation
vvp simulation/mac_sim

echo "RTL simulation completed."

# Check if VCD waveform was generated
if [ -f mac_tb.vcd ]; then
    mv mac_tb.vcd simulation/mac_tb.vcd
    echo "VCD waveform generated:"
    echo "simulation/mac_tb.vcd"
else
    echo "WARNING: VCD file was not found."
fi

echo ""
echo "To view the waveform using GTKWave:"
echo ""
echo "    gtkwave simulation/mac_tb.vcd"
echo ""

echo "============================================"
echo "RTL Simulation Complete"
echo "============================================"
