#!/bin/bash

# ============================================================
# 08 - Final GDSII Generation
# ============================================================
#
# This script runs the final stages of the OpenROAD
# RTL-to-GDSII physical design flow.
#
# The design has already completed:
#
#   - Synthesis
#   - Floorplanning
#   - Placement
#   - Clock Tree Synthesis
#   - Global Routing
#   - Detailed Routing
#
# This stage performs:
#
#   1. Fill cell insertion
#   2. Final fill processing
#   3. Final merge
#   4. Final reporting
#   5. GDSII generation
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
echo "Starting Final GDSII Generation"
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
# Run Final Flow
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Final OpenROAD Flow"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" finish

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Final GDSII Generation Complete"
echo "============================================"

echo ""
echo "Expected final outputs:"
echo ""

echo "6_final.gds"
echo "6_final.def"
echo "6_final.odb"
echo "6_final.sdc"
echo "6_final.spef"
echo "6_final.v"

echo ""
echo "Expected final report:"
echo ""

echo "6_finish.rpt"

echo ""
echo "The final GDSII layout is:"
echo ""

echo "results/sky130hd/mac_top/base/6_final.gds"

echo ""
echo "============================================"
echo "RTL-to-GDSII Flow Successfully Completed"
echo "============================================"
