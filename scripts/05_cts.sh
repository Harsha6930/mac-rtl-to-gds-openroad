#!/bin/bash

# ============================================================
# 05 - Clock Tree Synthesis (CTS)
# ============================================================
#
# This script runs Clock Tree Synthesis using OpenROAD.
#
# CTS creates a physical clock distribution network that
# connects the clock source to sequential elements in the
# design.
#
# CTS helps control:
#
#   - Clock skew
#   - Clock latency
#   - Clock propagation
#   - Clock buffering
#   - Clock distribution
#
# Input:
#
#   3_5_place_dp.odb
#
# Output:
#
#   4_1_cts.odb
#   4_cts.odb
#
# Report:
#
#   4_cts_final.rpt
#
# ============================================================

set -e

# ------------------------------------------------------------
# Project Information
# ------------------------------------------------------------

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# OpenROAD Flow Scripts installation
ORFS_DIR="/OpenROAD-flow-scripts"

# OpenROAD Flow Scripts flow directory
FLOW_DIR="$ORFS_DIR/flow"

# Design configuration
DESIGN_CONFIG="designs/mac/config.mk"

echo "============================================"
echo "Starting Clock Tree Synthesis"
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

echo ""
echo "Design configuration:"
echo "$DESIGN_CONFIG"

# ------------------------------------------------------------
# Check OpenROAD Flow Scripts
# ------------------------------------------------------------

if [ ! -d "$FLOW_DIR" ]; then
    echo ""
    echo "ERROR: OpenROAD Flow Scripts flow directory not found."
    echo ""
    echo "Expected:"
    echo "$FLOW_DIR"
    exit 1
fi

# ------------------------------------------------------------
# Move to OpenROAD Flow Scripts flow directory
# ------------------------------------------------------------

cd "$FLOW_DIR"

# ------------------------------------------------------------
# Run CTS
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Clock Tree Synthesis"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 4_cts

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Clock Tree Synthesis Complete"
echo "============================================"

echo ""
echo "Expected CTS database:"
echo ""

echo "4_1_cts.odb"

echo ""
echo "Expected CTS database after final CTS processing:"
echo ""

echo "4_cts.odb"

echo ""
echo "Expected CTS report:"
echo ""

echo "4_cts_final.rpt"

echo ""
echo "Expected CTS visualization files:"
echo ""

echo "cts_default_clk.webp"
echo "cts_default_clk_layout.webp"

echo ""
echo "Expected output directory:"
echo ""

echo "results/sky130hd/mac_top/base/"

echo ""
echo "Expected report directory:"
echo ""

echo "reports/sky130hd/mac_top/base/"
