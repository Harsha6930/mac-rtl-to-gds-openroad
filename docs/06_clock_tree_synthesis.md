# 06 - Clock Tree Synthesis (CTS)

## 1. Purpose

After standard-cell placement, the design has a physical location for the logic cells.

However, the clock signal still needs to be physically distributed to all sequential elements.

The clock is a critical signal because it controls when sequential elements such as flip-flops capture data.

The purpose of Clock Tree Synthesis (CTS) is to create a physical clock distribution network.

The CTS process attempts to distribute the clock signal while controlling:

- Clock skew
- Clock latency
- Clock transition
- Clock timing
- Clock signal integrity

The flow is:

3_5_place_dp.odb
        |
        v
Clock Tree Synthesis
        |
        v
Clock Buffer Insertion
        |
        v
Clock Tree Balancing
        |
        v
Timing Optimization
        |
        v
4_1_cts.odb
        |
        v
4_cts.odb
        |
        v
Global Routing


---

# 2. Starting Point

The CTS stage starts after detailed placement.

The main input is:

3_5_place_dp.odb

This database contains the design after:

- Floorplanning
- Tapcell insertion
- PDN generation
- Global placement
- I/O placement
- Placement optimization
- Detailed placement

At this point, the standard cells have legal physical locations.

The next task is to build the physical clock network.


---

# 3. Running CTS

The OpenROAD Flow Scripts environment was entered using:

cd /OpenROAD-flow-scripts/flow

The OpenROAD environment was loaded using:

source ../env.sh

The CTS stage was executed using:

make DESIGN_CONFIG=designs/mac/config.mk cts

The command can be understood as:

make
    |
    +-- DESIGN_CONFIG=designs/mac/config.mk
    |
    +-- cts

The `cts` target executes the Clock Tree Synthesis stage.


---

# 4. Why a Clock Tree Is Required

The clock signal originates from a clock input.

For example:

clk
 |
 +---------------------> Flip-Flop 1
 |
 +---------------------> Flip-Flop 2
 |
 +---------------------> Flip-Flop 3
 |
 +---------------------> Flip-Flop 4

If the clock is distributed directly, different flip-flops may receive the clock at different times.

This difference is called:

Clock Skew

The purpose of CTS is to create a controlled clock distribution network.


---

# 5. Clock Skew

Clock skew is the difference in clock arrival time between different sequential elements.

For example:

Clock arrives at Flip-Flop 1:

10.0 ns

Clock arrives at Flip-Flop 2:

10.5 ns

The skew is:

0.5 ns

Large clock skew can cause timing problems.

CTS attempts to minimize and control the clock skew across the design.


---

# 6. Clock Latency

Clock latency is the time required for the clock signal to travel from the clock source to a sequential element.

For example:

Clock Source
    |
    | 2 ns
    v
Clock Buffer
    |
    | 1 ns
    v
Flip-Flop

The clock latency is related to the total delay through the clock distribution network.

CTS attempts to create a balanced clock network with controlled latency.


---

# 7. Clock Tree Structure

The clock distribution network can be represented as:

Clock Input
    |
    v
Clock Buffer
    |
    +----------------+
    |                |
    v                v
Buffer             Buffer
    |                |
    +-----+      +---+
          |      |
          v      v
        FF1     FF2
          
          |
          v
        FF3

The actual clock network may contain multiple levels of clock buffers.

The number and placement of buffers depend on:

- Number of clock sinks
- Physical distance
- Clock load
- Timing requirements
- Technology library


---

# 8. Clock Sinks

A clock sink is a sequential element that receives the clock signal.

Examples include:

- Flip-flops
- Registers
- Other sequential elements

The clock tree must distribute the clock to all required sinks.

For example:

Clock Source
      |
      v
Clock Tree
   /   |   \
  /    |    \
FF1   FF2   FF3
 |     |     |
FF4   FF5   FF6

All clock sinks must receive the clock with acceptable timing characteristics.


---

# 9. Clock Buffer Insertion

One of the major tasks during CTS is clock buffer insertion.

A clock buffer is inserted when necessary to:

- Drive clock loads
- Reduce signal degradation
- Control clock transition
- Balance clock paths

Without buffers, a single clock source may have difficulty driving many sequential elements.

A simplified structure is:

Clock Source
    |
    v
Clock Buffer
    |
    +---------+
    |         |
    v         v
 Buffer     Buffer
    |         |
    v         v
  FF1       FF2

The CTS engine determines where clock buffers should be inserted.


---

# 10. Why Clock Buffers Are Needed

The clock network may drive many flip-flops.

A single driver may not be capable of driving all loads efficiently.

A clock buffer tree distributes the load.

For example:

Without buffering:

Clock
 |
 +-- FF1
 +-- FF2
 +-- FF3
 +-- FF4
 +-- FF5
 +-- FF6

With buffering:

Clock
 |
 +-- Buffer
 |      |
 |      +-- FF1
 |      +-- FF2
 |      +-- FF3
 |
 +-- Buffer
        |
        +-- FF4
        +-- FF5
        +-- FF6

This creates a hierarchical clock distribution network.


---

# 11. Clock Tree Balancing

CTS attempts to balance the delay from the clock source to different clock sinks.

For example:

Clock Source
    |
    +---- 2 ns ---- FF1
    |
    +---- 2 ns ---- FF2
    |
    +---- 2 ns ---- FF3

The goal is to make the clock arrival times as similar as practical.

If one path is:

Clock Source
    |
    +---- 2 ns ---- FF1

and another is:

Clock Source
    |
    +---- 5 ns ---- FF2

the difference can cause clock skew.

CTS modifies the clock tree to improve balance.


---

# 12. CTS and Timing

The clock network directly affects timing analysis.

A simplified sequential timing path is:

FF1
 |
 | Data
 v
Combinational Logic
 |
 v
FF2

The data must arrive at FF2 at the correct time relative to the clock.

The timing relationship depends on:

- Clock period
- Clock arrival time
- Clock skew
- Data path delay
- Setup time
- Hold time

Therefore, the clock tree must be considered during timing analysis.


---

# 13. Clock Period Used in This Project

The design configuration specifies:

export CLOCK_PERIOD = 10.0

The clock period is:

10 ns

The corresponding target frequency is:

100 MHz

The clock tree must therefore operate within the timing constraints of the design.


---

# 14. CTS Timing Repair

The configuration used in the project contains:

export SKIP_CTS_REPAIR_TIMING = 1

This means that CTS timing repair was skipped in this configuration.

This setting controls whether additional timing repair is performed as part of the CTS stage.

The clock tree is still constructed, but the specific CTS repair operation controlled by this variable is disabled.

This configuration was used to allow the design flow to proceed successfully.


---

# 15. CTS Output

The CTS process generated:

4_1_cts.odb

This represents the design after the main CTS process.

The flow also generated:

4_cts.odb

This represents the CTS-stage design database used in the flow.

The exact intermediate database names can depend on the ORFS version and flow configuration.

The important point is that the design now contains the physically implemented clock network.


---

# 16. What Changed After CTS

Before CTS:

3_5_place_dp.odb

The standard cells were placed, but the clock distribution network had not yet been physically constructed.

After CTS:

4_1_cts.odb

The clock tree has been inserted.

The physical design now contains:

- Standard cells
- Clock buffers
- Clock routing structure
- Clock distribution network

The design is now ready for signal routing.


---

# 17. CTS Reports

The CTS stage generated:

reports/4_cts_final.rpt

This report provides information about the clock tree and CTS stage.

The report can be viewed using:

cat reports/4_cts_final.rpt

or:

less reports/4_cts_final.rpt


---

# 18. CTS Visualization

The flow generated clock-tree visualizations:

cts_default_clk.webp

cts_default_clk_layout.webp

These images can be found in:

reports/

They provide a visual representation of the clock tree.

The project repository stores these visualizations in:

screenshots/

The copied files include:

screenshots/cts_default_clk.webp

screenshots/cts_default_clk_layout.webp


---

# 19. Clock Tree Visualization

The clock tree can conceptually be represented as:

                    Clock Input
                         |
                         v
                  Clock Buffer
                   /         \
                  /           \
                 v             v
          Clock Buffer     Clock Buffer
            /     \          /     \
           /       \        /       \
          v         v      v         v
         FF1       FF2    FF3       FF4

The actual clock tree generated by OpenROAD may contain more levels and buffers.


---

# 20. CTS and Clock Skew

The main purpose of clock-tree balancing is to control skew.

Suppose:

Clock arrival at FF1 = 2.0 ns

Clock arrival at FF2 = 2.1 ns

Then:

Clock Skew = 0.1 ns

CTS attempts to keep the clock arrival differences within acceptable limits.

The final clock quality depends on:

- Physical placement
- Buffer selection
- Wire length
- Clock load
- Routing


---

# 21. CTS and Clock Transition

Clock transition refers to how quickly the clock signal changes between logic levels.

A clock signal with poor transition characteristics can cause:

- Timing problems
- Increased power
- Signal integrity issues

Clock buffers help maintain acceptable clock transitions across the clock tree.


---

# 22. CTS and Power

Clock networks can consume significant dynamic power because the clock switches continuously.

Adding more clock buffers can improve timing but also increases:

- Area
- Power consumption

Therefore, CTS must balance:

Timing
+
Skew
+
Transition
+
Power
+
Area

The goal is to create a reliable clock network without excessive physical overhead.


---

# 23. CTS Database Flow

The CTS database flow is:

3_5_place_dp.odb
        |
        v
Clock Tree Synthesis
        |
        v
Clock Buffer Insertion
        |
        v
Clock Tree Balancing
        |
        v
Timing Analysis
        |
        v
4_1_cts.odb
        |
        v
4_cts.odb
        |
        v
Global Routing


---

# 24. CTS in the Complete ASIC Flow

The complete flow is now:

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
Detailed Routing
    |
    v
Filler Insertion
    |
    v
Final Reports
    |
    v
GDSII


---

# 25. Why CTS Is Required Before Routing

The clock tree is part of the physical design.

The clock network must be physically implemented before final routing.

The flow therefore becomes:

Placement
    |
    v
Clock Tree Synthesis
    |
    v
Clock Network
    |
    v
Global Routing
    |
    v
Detailed Routing

The routing stage must account for the clock network along with other signal connections.


---

# 26. CTS Stage Summary

Tool:

OpenROAD

Input:

3_5_place_dp.odb

Main operation:

Clock Tree Synthesis

Main tasks:

- Clock buffer insertion
- Clock tree construction
- Clock skew balancing
- Clock transition control

Main outputs:

4_1_cts.odb

4_cts.odb

Main report:

4_cts_final.rpt

Clock visualizations:

cts_default_clk.webp

cts_default_clk_layout.webp

Next stage:

Global Routing


---

# 27. Final State After CTS

At the end of CTS:

- Standard cells are placed
- I/O pins are placed
- Power distribution exists
- Clock buffers have been inserted
- Clock tree has been constructed
- Clock distribution is physically represented
- The design is ready for signal routing

The next stage is:

Global Routing

Global routing determines the approximate routing paths for all signal connections before detailed routing creates the final physical wires.
