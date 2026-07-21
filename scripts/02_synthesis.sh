#!/bin/bash

# ============================================================
# 02 - RTL Synthesis
# ============================================================
#
# This script runs the synthesis stage of the OpenROAD
# RTL-to-GDSII flow.
#
# Tools:
#   Yosys
#   OpenROAD Flow Scripts
#
# Input:
#   RTL source files
#   SDC timing constraints
#   Design configuration
#
# Output:
#   Synthesized netlist
#   Synthesized OpenROAD database
#   Timing constraints
#   Synthesis reports
#
# ============================================================

set -e

# Project root
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# OpenROAD Flow Scripts directory
ORFS_DIR="/OpenROAD-flow-scripts"

# OpenROAD Flow Scripts flow directory
FLOW_DIR="$ORFS_DIR/flow"

echo "============================================"
echo "Starting RTL Synthesis"
echo "============================================"

echo ""
echo "Project root:"
echo "$PROJECT_ROOT"

echo ""
echo "OpenROAD Flow Scripts:"
echo "$ORFS_DIR"

echo ""
echo "Flow directory:"
echo "$FLOW_DIR"

# Check that the OpenROAD Flow Scripts directory exists
if [ ! -d "$FLOW_DIR" ]; then
    echo "ERROR: OpenROAD Flow Scripts flow directory not found."
    echo "Expected:"
    echo "$FLOW_DIR"
    exit 1
fi

# Move to OpenROAD Flow Scripts flow directory
cd "$FLOW_DIR"

echo ""
echo "Running synthesis using OpenROAD Flow Scripts..."
echo ""

make DESIGN_CONFIG=designs/mac/config.mk synth

echo ""
echo "============================================"
echo "Synthesis Complete"
echo "============================================"

echo ""
echo "Expected synthesis outputs:"
echo ""

echo "1_synth.odb"
echo "1_synth.sdc"
echo "1_2_yosys.v"

echo ""
echo "Expected synthesis reports:"
echo ""

echo "synth_check.txt"
echo "synth_stat.txt"

echo ""
echo "The generated files are normally located under:"
echo ""

echo "results/sky130hd/mac_top/base/"
echo "reports/sky130hd/mac_top/base/"
