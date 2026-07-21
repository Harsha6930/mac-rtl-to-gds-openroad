#!/bin/bash

# ============================================================
# 03 - Floorplanning
# ============================================================
#
# This script runs the floorplanning stage of the OpenROAD
# RTL-to-GDSII flow.
#
# The floorplanning process includes:
#
#   1. Initial floorplan
#   2. Macro floorplan processing
#   3. Tapcell insertion
#   4. Power Distribution Network (PDN) generation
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
echo "Starting Floorplanning"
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
# Run Floorplan Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Floorplan"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_floorplan

# ------------------------------------------------------------
# Run Macro Floorplan Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Macro Floorplan Stage"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_2_floorplan_macro

# ------------------------------------------------------------
# Run Tapcell Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Tapcell Insertion"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_3_floorplan_tapcell

# ------------------------------------------------------------
# Run PDN Generation
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Power Distribution Network"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_4_floorplan_pdn

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Floorplanning Complete"
echo "============================================"

echo ""
echo "Expected physical design databases:"
echo ""

echo "2_1_floorplan.odb"
echo "2_2_floorplan_macro.odb"
echo "2_3_floorplan_tapcell.odb"
echo "2_4_floorplan_pdn.odb"

echo ""
echo "The final floorplan report is:"
echo ""

echo "2_floorplan_final.rpt"

echo ""
echo "Expected output directory:"
echo ""

echo "results/sky130hd/mac_top/base/"

echo ""
echo "Expected report directory:"
echo ""

echo "reports/sky130hd/mac_top/base/"#!/bin/bash

# ============================================================
# 03 - Floorplanning
# ============================================================
#
# This script runs the floorplanning stage of the OpenROAD
# RTL-to-GDSII flow.
#
# The floorplanning process includes:
#
#   1. Initial floorplan
#   2. Macro floorplan processing
#   3. Tapcell insertion
#   4. Power Distribution Network (PDN) generation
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
echo "Starting Floorplanning"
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
# Run Floorplan Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Floorplan"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_floorplan

# ------------------------------------------------------------
# Run Macro Floorplan Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Macro Floorplan Stage"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_2_floorplan_macro

# ------------------------------------------------------------
# Run Tapcell Stage
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Tapcell Insertion"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_3_floorplan_tapcell

# ------------------------------------------------------------
# Run PDN Generation
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Running Power Distribution Network"
echo "============================================"

make DESIGN_CONFIG="$DESIGN_CONFIG" 2_4_floorplan_pdn

# ------------------------------------------------------------
# Completed
# ------------------------------------------------------------

echo ""
echo "============================================"
echo "Floorplanning Complete"
echo "============================================"

echo ""
echo "Expected physical design databases:"
echo ""

echo "2_1_floorplan.odb"
echo "2_2_floorplan_macro.odb"
echo "2_3_floorplan_tapcell.odb"
echo "2_4_floorplan_pdn.odb"

echo ""
echo "The final floorplan report is:"
echo ""

echo "2_floorplan_final.rpt"

echo ""
echo "Expected output directory:"
echo ""

echo "results/sky130hd/mac_top/base/"

echo ""
echo "Expected report directory:"
echo ""

echo "reports/sky130hd/mac_top/base/"
