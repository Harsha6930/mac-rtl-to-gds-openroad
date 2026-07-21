# 05 - Standard Cell Placement

## 1. Purpose

After floorplanning, the design has:

- A defined die area
- A defined core area
- I/O locations
- Tap cells
- Power distribution network

However, the standard cells implementing the actual logic have not yet been placed at their final physical locations.

The placement stage determines where the standard cells should be physically located inside the core.

The placement process attempts to:

- Minimize wire length
- Reduce routing congestion
- Meet timing requirements
- Maintain legal cell placement
- Provide good physical implementation for later routing

The flow is:

2_4_floorplan_pdn.odb
        |
        v
Global Placement
        |
        v
I/O Placement
        |
        v
Global Placement
        |
        v
Timing Optimization / Resizing
        |
        v
Detailed Placement
        |
        v
3_5_place_dp.odb
        |
        v
Clock Tree Synthesis


---

# 2. Starting Point

The placement stage starts from:

2_4_floorplan_pdn.odb

This is the database produced at the end of floorplanning.

At this point the design contains:

- The synthesized standard-cell netlist
- Die boundaries
- Core boundaries
- I/O information
- Tap cells
- Power distribution network

The next task is to physically place the standard cells.


---

# 3. Running the Placement Stage

The OpenROAD Flow Scripts environment was entered using:

cd /OpenROAD-flow-scripts/flow

The OpenROAD environment was loaded using:

source ../env.sh

The placement stage was executed using:

make DESIGN_CONFIG=designs/mac/config.mk place

The command can be understood as:

make
    |
    +-- DESIGN_CONFIG=designs/mac/config.mk
    |
    +-- place

The `place` target runs the complete placement flow.

The flow automatically executes the required placement steps.


---

# 4. What Is a Standard Cell?

A standard cell is a pre-designed digital logic building block.

Examples include:

- AND gates
- OR gates
- NOT gates
- NAND gates
- NOR gates
- Flip-flops
- Buffers
- Inverters

The synthesized design is built using these standard cells.

For example, an RTL operation such as:

a + b

may be synthesized into a network of standard cells.

The placement stage determines where those cells are physically located on the chip.


---

# 5. Logical Design vs Physical Design

Before placement, the design is primarily represented as a logical network.

The logical network contains:

Cells
    |
    +-- Inputs
    |
    +-- Outputs
    |
    +-- Nets

The physical design must determine:

Cell 1 -> Physical Location A

Cell 2 -> Physical Location B

Cell 3 -> Physical Location C

Therefore, placement converts:

Logical connectivity

into:

Logical connectivity
        +
Physical locations


---

# 6. Why Placement Is Required

Routing cannot be performed efficiently until the cells have physical locations.

The routing tool must know:

- Where source cells are located
- Where destination cells are located
- Where pins are located
- Where wires need to travel

Therefore:

Floorplan
    |
    v
Placement
    |
    v
Clock Tree Synthesis
    |
    v
Routing

Placement is therefore the stage that physically organizes the standard cells before clock and signal routing.


---

# 7. Placement Stages in This Project

The placement flow generated the following databases:

3_1_place_gp_skip_io.odb

3_2_place_iop.odb

3_3_place_gp.odb

3_4_place_resized.odb

3_5_place_dp.odb

These represent different stages of physical placement.

The process is:

2_4_floorplan_pdn.odb
        |
        v
3_1_place_gp_skip_io.odb
        |
        v
3_2_place_iop.odb
        |
        v
3_3_place_gp.odb
        |
        v
3_4_place_resized.odb
        |
        v
3_5_place_dp.odb


---

# 8. Stage 3_1 - Initial Global Placement

The first placement output is:

3_1_place_gp_skip_io.odb

The `gp` in the filename means:

Global Placement

Global placement attempts to find suitable approximate locations for the standard cells.

At this stage, the cells are not necessarily placed in their final legal positions.

The placement algorithm considers factors such as:

- Wire length
- Cell density
- Routing congestion
- Timing

The goal is to find a good overall distribution of cells.

The initial global placement can be visualized as:

+---------------------------+
|                           |
|   o   o     o  o          |
|      o  o                 |
| o       o     o           |
|                           |
|     o   o       o         |
|                           |
+---------------------------+

The `o` symbols represent cells distributed across the core.

At this stage, the placement is approximate.


---

# 9. Why Global Placement Is Used

If cells were placed randomly, the result could have:

- Very long connections
- High congestion
- Timing problems
- Difficult routing

Global placement attempts to organize the cells so that connected cells are generally placed closer together.

For example:

Cell A -------------------- Cell B

would ideally become:

Cell A ---- Cell B

This reduces the required wire length.

Shorter wires generally help reduce:

- Delay
- Routing resources
- Congestion


---

# 10. Stage 3_2 - I/O Placement

The next output is:

3_2_place_iop.odb

The `iop` portion refers to:

I/O Placement

This stage determines or refines the physical locations of the input and output pins.

The design has external ports such as:

- Clock
- Reset
- Data inputs
- Data outputs

These ports must have physical locations on the chip boundary.

The I/O placement process determines where these ports are physically located.

The flow is:

3_1_place_gp_skip_io.odb
        |
        v
I/O Placement
        |
        v
3_2_place_iop.odb


---

# 11. Why I/O Placement Matters

The physical location of I/O pins affects:

- Wire length
- Routing congestion
- Timing
- Chip organization

For example, if a signal enters on the left side of the chip but the logic it connects to is on the far right side, the signal may require a long route.

Therefore, I/O placement is important for physical implementation.


---

# 12. Stage 3_3 - Global Placement

The next output is:

3_3_place_gp.odb

This represents another global-placement stage after I/O placement.

The placement engine now considers the updated physical environment.

The flow is:

3_1_place_gp_skip_io.odb
        |
        v
I/O Placement
        |
        v
3_2_place_iop.odb
        |
        v
Global Placement
        |
        v
3_3_place_gp.odb

The cells are globally distributed to improve the overall physical implementation.


---

# 13. Placement Optimization

During global placement, the tool attempts to optimize several objectives.

Important objectives include:

## Wire Length

The tool tries to reduce the total estimated length of connections.

Shorter wires generally result in:

- Lower delay
- Lower routing demand

## Congestion

The tool attempts to avoid areas where too many connections would need to pass through a small region.

High congestion can make routing difficult or impossible.

## Density

Cells should be distributed appropriately across the core.

Very dense areas can create routing problems.

## Timing

Critical paths should be physically organized so that timing requirements can be met.

The placement process therefore attempts to balance:

Wire Length
+
Congestion
+
Density
+
Timing


---

# 14. Stage 3_4 - Resizing and Timing Optimization

The next output is:

3_4_place_resized.odb

This stage involves resizing or optimizing cells to improve timing and physical performance.

The tool can change the size or type of standard cells.

For example, a weak buffer may be replaced by a stronger buffer.

A simplified example is:

Small Buffer
    |
    v
Large Buffer

A stronger cell can drive a larger load more effectively.

However, larger cells consume more area and power.

Therefore, the tool must balance:

Timing
+
Area
+
Power


---

# 15. Why Cell Resizing Is Required

Signals have propagation delay.

A signal traveling through a long path or driving a large number of cells can become slow.

For example:

Driver
   |
   +------ Load 1
   +------ Load 2
   +------ Load 3
   +------ Load 4
   +------ Load 5

The driver may need to be stronger.

The tool can replace it with a stronger standard cell.

This can improve timing.

However, stronger cells may:

- Occupy more area
- Consume more power

Therefore, timing optimization is performed carefully.


---

# 16. Timing and Placement

The design has a clock constraint:

CLOCK_PERIOD = 10.0

This corresponds to:

100 MHz

The placement tool attempts to create a physical arrangement that allows the design to meet the timing requirements.

Timing-critical paths are particularly important.

A simplified timing path is:

Flip-Flop
    |
    v
Combinational Logic
    |
    v
Flip-Flop

The signal must arrive at the destination flip-flop within the required clock period.

Physical placement affects:

- Wire length
- Wire delay
- Cell delay

Therefore, placement and timing are closely connected.


---

# 17. Stage 3_5 - Detailed Placement

The final placement output is:

3_5_place_dp.odb

The `dp` portion refers to:

Detailed Placement

Detailed placement takes the globally placed cells and moves them into legal physical positions.

The goal is to ensure that:

- Cells are aligned to legal rows
- Cells do not overlap
- Cells follow placement rules
- Cells are positioned correctly for routing

The flow is:

3_4_place_resized.odb
        |
        v
Detailed Placement
        |
        v
3_5_place_dp.odb


---

# 18. Global Placement vs Detailed Placement

These two stages have different purposes.

## Global Placement

Global placement focuses on finding good approximate locations.

The cells may not yet be legally placed.

The main objectives are:

- Wire length
- Congestion
- Density
- Timing

## Detailed Placement

Detailed placement takes those approximate locations and makes them physically legal.

The cells are adjusted to:

- Legal rows
- Legal positions
- Non-overlapping locations

Therefore:

Global Placement
    |
    | Approximate optimization
    v
Detailed Placement
    |
    | Legal physical positions
    v
Final Placement


---

# 19. Placement Report

The placement stage generated reports including:

reports/3_global_place.rpt

reports/3_resizer.rpt

reports/3_detailed_place.rpt

These reports provide information about different placement stages.

The reports are included in the project repository.

They provide evidence that the placement stage was completed.

The reports can be viewed using:

cat reports/3_global_place.rpt

cat reports/3_resizer.rpt

cat reports/3_detailed_place.rpt

Alternatively:

less reports/3_global_place.rpt

less reports/3_resizer.rpt

less reports/3_detailed_place.rpt


---

# 20. Placement Database Outputs

The placement flow generated:

3_1_place_gp_skip_io.odb

3_2_place_iop.odb

3_2_place_iop.tcl

3_3_place_gp.odb

3_4_place_resized.odb

3_5_place_dp.odb

These files represent different states of the physical design.

The final placement database is:

3_5_place_dp.odb

This database is passed to the next major stage:

Clock Tree Synthesis


---

# 21. Placement Flow Summary

The complete placement flow was:

2_4_floorplan_pdn.odb
        |
        v
Initial Global Placement
        |
        v
3_1_place_gp_skip_io.odb
        |
        v
I/O Placement
        |
        v
3_2_place_iop.odb
        |
        v
Global Placement
        |
        v
3_3_place_gp.odb
        |
        v
Cell Resizing / Timing Optimization
        |
        v
3_4_place_resized.odb
        |
        v
Detailed Placement
        |
        v
3_5_place_dp.odb
        |
        v
Clock Tree Synthesis


---

# 22. Placement in the Complete ASIC Flow

The complete flow up to placement is:

RTL
    |
    v
RTL Simulation
    |
    v
Yosys Synthesis
    |
    v
1_synth.odb
    |
    v
Floorplanning
    |
    v
2_4_floorplan_pdn.odb
    |
    v
Global Placement
    |
    v
I/O Placement
    |
    v
Timing Optimization
    |
    v
Detailed Placement
    |
    v
3_5_place_dp.odb
    |
    v
Clock Tree Synthesis
    |
    v
Global Routing
    |
    v
Detailed Routing
    |
    v
Filler Insertion
    |
    v
Final GDSII


---

# 23. Why Placement Is Important

Placement is one of the most important physical-design stages.

The quality of placement affects:

- Timing
- Routing congestion
- Wire length
- Power
- Area

Poor placement can result in:

- Timing violations
- Routing congestion
- Long interconnects
- Increased power consumption
- Routing failures

Good placement makes the later stages easier.

The next stage, Clock Tree Synthesis, will use the placed design and create a physical clock distribution network.


---

# 24. Placement Stage Summary

Tool:

OpenROAD

Input:

2_4_floorplan_pdn.odb

Main placement stages:

1. Global placement
2. I/O placement
3. Global placement
4. Timing optimization / cell resizing
5. Detailed placement

Main output:

3_5_place_dp.odb

Reports:

3_global_place.rpt

3_resizer.rpt

3_detailed_place.rpt

Next stage:

Clock Tree Synthesis (CTS)


---

# 25. Final State After Placement

At the end of placement:

- Standard cells have physical locations
- Cells are legally placed
- I/O pins have physical locations
- Placement has been optimized
- Timing optimization has been performed
- The design is ready for clock tree synthesis

The final placement database is:

3_5_place_dp.odb

The next stage is:

Clock Tree Synthesis

The purpose of CTS is to physically distribute the clock signal to sequential elements while controlling:

- Clock skew
- Clock latency
- Clock transition
- Clock timing

The next stage starts from:

3_5_place_dp.odb
