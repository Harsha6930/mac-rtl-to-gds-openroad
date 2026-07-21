#!/bin/bash

# ============================================================
# 06 - Global Routing
# ============================================================
#
# This script runs the Global Routing stage of the OpenROAD
# RTL-to-GDSII physical design flow.
#
# Global routing determines the approximate routing paths
# between placed cells before detailed routing creates the
# final physical wires and vias.
#
# Input:
#
#   CTS output
#
# Output:
#
#   5_1_grt.odb
#   route.guide
#
# Report:
#
#   5_global_route.rpt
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
echo "Starting Global Routing"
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
# Run Global Routing
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Global Routing"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 5_1_grt

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Global Routing Complete"
echo "============================================"

echo ""
echo "Expected Global Routing database:"
echo ""

echo "5_1_grt.odb"

echo ""
echo "Expected routing guide:"
echo ""

echo "route.guide"

echo ""
echo "Expected Global Routing report:"
echo ""

echo "5_global_route.rpt"

echo ""
echo "Expected antenna report/log:"
echo ""

echo "grt_antennas.log"

echo ""
echo "Expected output directory:"
echo ""

echo "results/sky130hd/mac_top/base/"

echo ""
echo "Expected report directory:"
echo ""

echo "reports/sky130hd/mac_top/base/"
