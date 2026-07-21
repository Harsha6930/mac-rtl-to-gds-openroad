#!/bin/bash

# ============================================================
# 07 - Detailed Routing
# ============================================================
#
# This script runs the Detailed Routing stage of the
# OpenROAD RTL-to-GDSII physical design flow.
#
# Detailed routing converts the global routing plan into
# actual physical metal wires and vias.
#
# This project encountered an OpenMP threading issue during
# detailed routing.
#
# The issue was resolved by limiting OpenMP to one thread.
#
# The environment variables used were:
#
#   OMP_NUM_THREADS=1
#   OMP_THREAD_LIMIT=1
#
# The successful detailed routing result was:
#
#   5_2_route.odb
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
echo "Starting Detailed Routing"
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
# OpenMP Configuration
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Configuring OpenMP"
echo "============================================"

export OMP_NUM_THREADS=1
export OMP_THREAD_LIMIT=1

echo ""
echo "OMP_NUM_THREADS:"
echo "$OMP_NUM_THREADS"

echo ""
echo "OMP_THREAD_LIMIT:"
echo "$OMP_THREAD_LIMIT"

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
# Run Detailed Routing
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Detailed Routing"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 5_2_route

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Detailed Routing Complete"
echo "============================================"

echo ""
echo "Expected Detailed Routing database:"
echo ""

echo "5_2_route.odb"

echo ""
echo "Expected DRC report:"
echo ""

echo "5_route_drc.rpt"

echo ""
echo "Expected antenna report:"
echo ""

echo "drt_antennas.log"

echo ""
echo "The successful routing database is:"
echo ""

echo "results/sky130hd/mac_top/base/5_2_route.odb"

echo ""
echo "The routing DRC report is:"
echo ""

echo "reports/sky130hd/mac_top/base/5_route_drc.rpt"

echo ""
echo "============================================"
echo "Detailed Routing Successfully Completed"
echo "============================================"
