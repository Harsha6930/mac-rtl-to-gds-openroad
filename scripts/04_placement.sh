#!/bin/bash

# ============================================================
# 04 - Placement
# ============================================================
#
# This script runs the placement stage of the OpenROAD
# RTL-to-GDSII flow.
#
# Placement takes the standard cells from the synthesized
# netlist and physically places them inside the floorplanned
# core area.
#
# The placement flow includes:
#
#   1. Global placement with IO placement skipped
#   2. IO placement
#   3. Global placement
#   4. Placement resizing / optimization
#   5. Detailed placement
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
echo "Starting Placement"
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
    echo "ERROR: OpenROAD Flow Scripts directory not found."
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
# Placement Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Placement"
echo "============================================"

echo ""
echo "Running complete placement flow..."

make DESIGN_CONFIG="$DESIGN_CONFIG" place

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Placement Complete"
echo "============================================"

echo ""
echo "Expected placement databases:"
echo ""

echo "3_1_place_gp_skip_io.odb"
echo "3_2_place_iop.odb"
echo "3_3_place_gp.odb"
echo "3_4_place_resized.odb"
echo "3_5_place_dp.odb"

echo ""
echo "Expected placement reports:"
echo ""

echo "3_global_place.rpt"
echo "3_resizer.rpt"
echo "3_detailed_place.rpt"

echo ""
echo "The final placement database is:"
echo ""

echo "3_5_place_dp.odb"

echo ""
echo "This database is used as the input for"
echo "Clock Tree Synthesis (CTS)."

echo ""
echo "Expected output directory:"
echo ""

echo "results/sky130hd/mac_top/base/"

echo ""
echo "Expected report directory:"
echo ""

echo "reports/sky130hd/mac_top/base/"
