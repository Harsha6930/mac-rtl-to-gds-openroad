# 07 - Global Routing

## 1. Purpose

After Clock Tree Synthesis (CTS), the design contains:

- Standard cells
- Placed logic
- Clock buffers
- Clock tree
- Power distribution network
- Physical I/O locations

However, the signal wires have not yet been completely routed.

The next step is Global Routing.

Global routing determines approximate routing paths for the connections in the design.

It does not create the final detailed physical wires.

The flow is:

3_5_place_dp.odb
        |
        v
Clock Tree Synthesis
        |
        v
4_cts.odb
        |
        v
Global Routing
        |
        v
5_1_grt.odb
        |
        v
Detailed Routing
        |
        v
5_2_route.odb


---

# 2. Starting Point

The global routing stage starts from the design after CTS.

The main input is:

4_cts.odb

This database contains the design after:

- Synthesis
- Floorplanning
- Placement
- Clock Tree Synthesis

The clock tree has already been constructed.

The next task is to determine how all remaining signal connections should travel through the routing resources of the chip.


---

# 3. Running Global Routing

The OpenROAD Flow Scripts environment was entered using:

cd /OpenROAD-flow-scripts/flow

The OpenROAD environment was loaded using:

source ../env.sh

The global routing stage was executed using:

make DESIGN_CONFIG=designs/mac/config.mk global_route

The command can be understood as:

make
    |
    +-- DESIGN_CONFIG=designs/mac/config.mk
    |
    +-- global_route

The `global_route` target runs the global-routing stage.


---

# 4. What Is Routing?

Routing is the process of creating physical connections between cells.

For example, suppose two cells are logically connected:

Cell A
  |
  | Logical Net
  |
Cell B

The physical implementation must create an actual metal connection:

Cell A
  |
  +----------------------+
                         |
                         |
                         v
                       Cell B

The physical wire is implemented using metal layers and vias.

Routing therefore converts logical net connectivity into physical interconnect.


---

# 5. Why Routing Is Required

After synthesis, the design is represented as a logical network.

For example:

A -> B
B -> C
C -> D

The physical design must determine:

- Where the wires should go
- Which metal layers should be used
- Where vias should be placed
- How to avoid obstacles
- How to avoid congestion

Routing therefore connects the physical implementation of the circuit.


---

# 6. Routing Resources

Modern chips contain multiple metal layers.

A simplified example is:

Metal 4
---------------------------->

Metal 3
<----------------------------

Metal 2
---------------------------->

Metal 1
<----------------------------

Different metal layers may have preferred routing directions.

For example:

Metal 1: Horizontal
Metal 2: Vertical
Metal 3: Horizontal
Metal 4: Vertical

The actual direction depends on the technology and routing rules.


---

# 7. Routing Tracks

The chip contains predefined routing tracks.

These tracks provide legal locations where wires can be placed.

A simplified representation is:

+--------------------------------+
| | | | | | | | | | | | | | | |  |
|--------------------------------|
| | | | | | | | | | | | | | | |  |
|--------------------------------|
| | | | | | | | | | | | | | | |  |
+--------------------------------+

The router must use available routing resources efficiently.


---

# 8. Global Routing vs Detailed Routing

Routing is divided into two major stages:

1. Global Routing
2. Detailed Routing

They have different responsibilities.

Global Routing determines:

- Approximate routing paths
- Routing regions
- Metal layer usage
- Routing congestion
- Routing resource allocation

Detailed Routing determines:

- Exact wire locations
- Exact metal shapes
- Exact vias
- Design-rule compliant routing


---

# 9. Global Routing

Global routing works with a simplified representation of the chip.

The chip is divided into routing regions.

These regions are commonly represented as a routing grid.

A simplified example:

+-----+-----+-----+-----+
|     |     |     |     |
| G1  | G2  | G3  | G4  |
|     |     |     |     |
+-----+-----+-----+-----+
|     |     |     |     |
| G5  | G6  | G7  | G8  |
|     |     |     |     |
+-----+-----+-----+-----+

The router determines which regions a connection should pass through.


---

# 10. Example of Global Routing

Suppose:

Cell A is located in region G1.

Cell B is located in region G8.

Global routing may determine:

G1
 |
 v
G2
 |
 v
G6
 |
 v
G8

This is an approximate routing path.

The actual wires are not yet finalized.

The detailed router later converts this route into exact physical wires.


---

# 11. Routing Congestion

One of the most important concerns during global routing is congestion.

Congestion occurs when too many nets attempt to use the same routing resources.

For example:

+-----+-----+-----+
|     |     |     |
|     | ### |     |
+-----+-----+-----+
|     | ### |     |
+-----+-----+-----+
|     | ### |     |
+-----+-----+-----+

The `###` region represents a congested routing area.

High congestion can make detailed routing difficult or impossible.

Therefore, global routing attempts to distribute routing demand across available resources.


---

# 12. Routing Demand and Capacity

Each routing region has a certain routing capacity.

For example:

Routing Capacity = 10 tracks

Routing Demand = 8 tracks

This is acceptable.

But:

Routing Capacity = 10 tracks

Routing Demand = 15 tracks

This creates congestion.

The global router attempts to keep routing demand within available capacity.


---

# 13. Global Routing and Timing

Routing affects timing because wires have resistance and capacitance.

A longer wire generally has:

- Higher resistance
- Higher capacitance
- Higher propagation delay

Therefore, routing decisions can affect timing.

The global router attempts to consider timing while determining routing paths.

A simplified path is:

Cell A
   |
   | Long wire
   |
   v
Cell B

A shorter path is generally preferred:

Cell A
   |
   +------+
          |
          v
        Cell B


---

# 14. Global Routing and Signal Integrity

Routing decisions also affect signal integrity.

Long or poorly routed connections may cause:

- Delay
- Crosstalk
- Signal degradation

The physical design flow attempts to create routing that satisfies the electrical requirements of the design.


---

# 15. Global Routing Output

The global routing stage generated:

5_1_grt.odb

This is the OpenROAD database after global routing.

The design also generated:

5_1_grt.sdc

This contains timing constraints associated with the stage.

The global routing stage also generates routing information used by detailed routing.


---

# 16. Route Guide

The flow generated:

route.guide

The route guide is used by the detailed routing stage.

It provides guidance about the approximate routing paths determined during global routing.

Conceptually:

Global Router
     |
     v
Approximate Routes
     |
     v
route.guide
     |
     v
Detailed Router


---

# 17. Why route.guide Is Important

The detailed router does not need to search the entire chip blindly.

The global router has already determined approximate routing regions.

The route guide communicates this information to the detailed routing stage.

Therefore:

Global Routing

determines:

"Where should this net approximately go?"

Detailed Routing

determines:

"Exactly which tracks and metal shapes should be used?"


---

# 18. Global Routing Report

The global routing stage generated:

reports/5_global_route.rpt

This report contains information about the global routing stage.

The report can be viewed using:

cat reports/5_global_route.rpt

or:

less reports/5_global_route.rpt


---

# 19. Global Routing Antenna Report

The flow also generated:

reports/grt_antennas.log

This file contains information related to antenna checking during global routing.

It can be viewed using:

cat reports/grt_antennas.log

In this project, the file was generated as part of the routing flow.


---

# 20. Global Routing Database

The important output is:

5_1_grt.odb

This database contains the design state after global routing.

The flow is:

4_cts.odb
    |
    v
Global Routing
    |
    +----> 5_1_grt.odb
    |
    +----> 5_1_grt.sdc
    |
    +----> route.guide
    |
    +----> 5_global_route.rpt
    |
    +----> grt_antennas.log


---

# 21. Difference Between ODB and route.guide

The ODB database represents the physical design database.

It contains information about:

- Cells
- Placement
- Nets
- Physical structures
- Routing information

The route guide is routing guidance generated for the detailed router.

Therefore:

5_1_grt.odb

represents the design database.

route.guide

provides routing guidance for detailed routing.


---

# 22. Global Routing in the Complete Flow

The physical design flow now looks like:

RTL
    |
    v
Simulation
    |
    v
Yosys Synthesis
    |
    v
Floorplanning
    |
    v
Placement
    |
    v
Clock Tree Synthesis
    |
    v
4_cts.odb
    |
    v
Global Routing
    |
    v
5_1_grt.odb
    |
    v
route.guide
    |
    v
Detailed Routing
    |
    v
5_2_route.odb


---

# 23. Why Global Routing Comes Before Detailed Routing

Detailed routing is computationally expensive.

If the detailed router had to determine every possible routing path from scratch, the problem would be much more difficult.

Global routing simplifies the problem.

The process is:

Step 1:

Global Router

Determines approximate paths.

Step 2:

Detailed Router

Determines exact physical implementation.

Therefore:

Logical Nets
    |
    v
Global Routing
    |
    | Approximate paths
    v
Detailed Routing
    |
    | Exact wires and vias
    v
Final Physical Routing


---

# 24. Global Routing vs Detailed Routing

## Global Routing

Input:

4_cts.odb

Output:

5_1_grt.odb

Main purpose:

- Determine routing regions
- Estimate congestion
- Allocate routing resources
- Generate routing guidance

Output guidance:

route.guide

---

## Detailed Routing

Input:

5_1_grt.odb

Main purpose:

- Create exact wire geometries
- Place exact vias
- Follow design rules
- Resolve routing conflicts

Output:

5_2_route.odb


---

# 25. Routing Layers

The Sky130 technology provides multiple routing layers.

The router uses these layers to connect cells.

A simplified example:

M1
 |
 | Horizontal routing
 |
VIA
 |
M2
 |
 | Vertical routing
 |
VIA
 |
M3
 |
 | Horizontal routing
 |

The exact layer usage depends on the technology rules and routing configuration.


---

# 26. Vias

A via is used to electrically connect different metal layers.

For example:

Metal 1
-------------------

        |
       VIA

        |

Metal 2
-------------------

The detailed router places vias where signals need to change metal layers.

Global routing may determine that a net should move from one routing layer to another.

Detailed routing determines the exact via location.


---

# 27. Routing Obstacles

The router must avoid physical obstacles.

Examples include:

- Standard cells
- Macro blocks
- Power rails
- Existing metal
- Design-rule restrictions

The router must find legal paths through the available routing resources.


---

# 28. Global Routing and Power Network

The chip already contains the power distribution network.

The signal router must consider existing physical structures.

The design contains:

- VDD
- VSS
- Power rails
- Power straps

The routing process must avoid conflicts with these structures.


---

# 29. Global Routing Completion

At the end of global routing, the design has:

- Standard-cell placement
- Clock tree
- Approximate signal routes
- Routing congestion information
- Routing guidance

The design is now ready for detailed routing.

The next input is:

5_1_grt.odb


---

# 30. Global Routing Stage Summary

Tool:

OpenROAD

Input:

4_cts.odb

Main operation:

Global Routing

Main tasks:

- Determine approximate routing paths
- Allocate routing resources
- Estimate congestion
- Consider routing capacity
- Generate routing guidance

Main output:

5_1_grt.odb

Other outputs:

5_1_grt.sdc

route.guide

Reports:

5_global_route.rpt

grt_antennas.log

Next stage:

Detailed Routing


---

# 31. Final State After Global Routing

At the end of global routing:

- The design is physically placed
- Clock tree is implemented
- Signal routing paths are planned
- Routing congestion has been evaluated
- Routing guidance has been generated

However, the final exact metal geometries have not yet been created.

The next stage is:

Detailed Routing

Detailed routing will convert the global routing plan into exact physical wires and vias while attempting to satisfy design rules.


---

# 32. Complete Physical Design Flow So Far

The flow completed so far is:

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
Placement
    |
    v
3_5_place_dp.odb
    |
    v
Clock Tree Synthesis
    |
    v
4_cts.odb
    |
    v
Global Routing
    |
    v
5_1_grt.odb
    |
    v
route.guide
    |
    v
Detailed Routing
    |
    v
5_2_route.odb


---

# 33. Key Concept

The most important concept to remember is:

Global Routing decides the approximate path.

Detailed Routing decides the exact physical implementation.

In simple terms:

Global Routing:

"Use this area and these routing resources."

Detailed Routing:

"Use these exact metal tracks, wires, and vias."

The next stage will take:

5_1_grt.odb

and:

route.guide

and perform detailed routing.
