# 04 - Floorplanning

## 1. Purpose

After RTL synthesis, the synthesized design must be converted into a physical layout.

The first major physical-design step is floorplanning.

Floorplanning determines the physical area in which the design will be implemented.

It defines:

- Die area
- Core area
- Standard-cell placement region
- I/O placement
- Physical design boundaries
- Tap cells
- Power distribution network

The flow at this point is:

RTL
    |
    v
Yosys Synthesis
    |
    v
1_synth.odb
    |
    v
OpenROAD Floorplanning
    |
    v
2_1_floorplan.odb
    |
    v
Macro Floorplan
    |
    v
Tapcell Insertion
    |
    v
Power Distribution Network
    |
    v
2_4_floorplan_pdn.odb
    |
    v
Placement


---

# 2. Why OpenROAD Is Used

Yosys is primarily a synthesis tool.

Yosys converts RTL into a synthesized gate-level representation.

OpenROAD is used for the physical implementation of the synthesized design.

OpenROAD performs physical-design operations such as:

- Floorplanning
- I/O placement
- Standard-cell placement
- Timing optimization
- Clock Tree Synthesis
- Global routing
- Detailed routing
- Filler insertion
- Physical verification
- GDSII generation

The transition is:

Yosys
    |
    | Synthesized design
    v
OpenROAD
    |
    v
Physical Layout


---

# 3. Starting Point

The floorplanning stage starts from the synthesized database:

1_synth.odb

The synthesized timing constraints are:

1_synth.sdc

The OpenROAD Flow Scripts flow loads these files before starting floorplanning.

The synthesized database contains the logical design that must now be given a physical representation.

At this stage, the design has already been synthesized, but the standard cells do not yet have their final physical locations.

Floorplanning establishes the physical environment required for the remaining physical-design stages.


---

# 4. Running the Floorplan Stage

The OpenROAD Flow Scripts environment was entered using:

cd /OpenROAD-flow-scripts/flow

The OpenROAD environment was loaded using:

source ../env.sh

The floorplanning stage was executed using:

make DESIGN_CONFIG=designs/mac/config.mk floorplan

The design configuration tells ORFS which design and technology platform to use.

The command can be understood as:

make
    |
    +-- DESIGN_CONFIG=designs/mac/config.mk
    |
    +-- floorplan

The `floorplan` target runs the floorplanning flow.

The flow automatically executes the required OpenROAD scripts for the floorplanning stage.


---

# 5. Design Configuration Used During Floorplanning

The design configuration contains:

export DESIGN_NAME = mac_top

export PLATFORM = sky130hd

export CLOCK_PORT = clk

export CLOCK_PERIOD = 10.0

export CORE_UTILIZATION = 40

export PLACE_DENSITY = 0.70

These parameters influence the physical implementation.

The configuration file used in the project is:

config/config.mk

The original ORFS configuration file was:

designs/mac/config.mk


---

# 6. Core Utilization

The configuration contains:

export CORE_UTILIZATION = 40

This specifies the target utilization of the core area.

The core contains the standard cells used to implement the synthesized design.

A target utilization of 40 means that the standard-cell area is targeted to occupy approximately 40% of the available core area.

The remaining area provides space for:

- Routing
- Clock networks
- Power distribution
- Physical design constraints
- Placement optimization

A higher utilization can reduce chip area but may cause routing congestion.

A lower utilization increases available whitespace but may increase the overall chip area.

For this project, a utilization of 40% was selected to provide sufficient whitespace for routing and physical implementation.


---

# 7. Placement Density

The configuration contains:

export PLACE_DENSITY = 0.70

This specifies the target placement density.

The placement density affects how tightly cells are packed during placement.

A higher density generally results in a more compact design but can increase routing congestion.

A lower density provides more whitespace for routing but can increase the physical area.

The value used in this project was:

0.70

This means the placement engine targets approximately 70% placement density in the relevant placement region.


---

# 8. Die Area and Core Area

The floorplan consists of two important regions:

## Die Area

The die is the complete physical area of the chip.

It represents the outer boundary of the design.

## Core Area

The core is the region inside the die where the standard cells are placed.

The relationship is approximately:

+--------------------------------+
|            DIE                 |
|                                |
|     +--------------------+     |
|     |                    |     |
|     |       CORE         |     |
|     |                    |     |
|     |  Standard Cells    |     |
|     |  Routing           |     |
|     |  Clock Network     |     |
|     |                    |     |
|     +--------------------+     |
|                                |
+--------------------------------+

The core is surrounded by a boundary region that provides space for physical structures and I/O.


---

# 9. I/O Placement

The physical locations of input and output pins must be defined.

I/O placement determines where signals enter and leave the chip.

The design contains signals such as:

- Clock
- Reset
- Data inputs
- Data outputs

The physical placement of these pins affects:

- Routing distance
- Routing congestion
- Timing
- Physical organization of the chip

The OpenROAD flow handles I/O placement during the floorplanning process.

At this point, the design transitions from a purely logical representation into a physical representation with defined chip boundaries and physical pin locations.


---

# 10. First Floorplan Database

The first major floorplanning output is:

2_1_floorplan.odb

This database represents the design after the initial floorplan has been created.

It contains the physical representation of the synthesized design with the initial die and core boundaries.

The flow also generates:

2_1_floorplan.sdc

This carries timing constraints into the physical-design stages.

The flow can therefore be represented as:

1_synth.odb
    |
    v
Initial Floorplanning
    |
    +-- Die boundary
    |
    +-- Core boundary
    |
    +-- Initial physical organization
    |
    v
2_1_floorplan.odb


---

# 11. Macro Floorplanning

The next stage generates:

2_2_floorplan_macro.odb

The flow also generates:

2_2_floorplan_macro.tcl

Macro floorplanning is normally important for designs containing large physical blocks such as:

- SRAMs
- ROMs
- IP blocks
- Analog blocks
- Large hard macros

These blocks are much larger than normal standard cells and must often be placed carefully before standard-cell placement.

The MAC design used in this project is primarily composed of standard cells and does not contain a large SRAM or other hard macro.

Therefore, the macro floorplanning stage does not involve manually placing a large memory macro.

However, this stage is still part of the standard ORFS flow.

The output is:

2_2_floorplan_macro.odb


---

# 12. Tapcell Insertion

The next stage generates:

2_3_floorplan_tapcell.odb

Tap cells are physical cells inserted into the standard-cell layout to satisfy well-tap requirements of the CMOS technology.

In CMOS technology, well regions must be properly connected to power supplies.

Tap cells provide the required well connections.

The purpose of tap cells includes:

- Preventing latch-up
- Providing well bias connections
- Meeting technology-specific physical requirements

Tap cells are not part of the functional RTL logic.

They are physical implementation cells required by the technology.

The flow is:

2_2_floorplan_macro.odb
    |
    v
Tapcell Insertion
    |
    v
2_3_floorplan_tapcell.odb


---

# 13. Power Distribution Network

The next major stage is PDN generation.

PDN stands for:

Power Distribution Network

The PDN distributes power and ground throughout the chip.

The power network provides connections for:

VDD

and:

VSS

The simplified structure is:

VDD
 |
 v
Power Rings
 |
 v
Power Straps
 |
 v
Standard Cell Power Rails
 |
 v
Standard Cells


VSS
 |
 v
Ground Network
 |
 v
Standard Cell Ground Rails
 |
 v
Standard Cells

The PDN is required to provide reliable power connections to the standard cells.


---

# 14. Why the PDN Is Required

Every standard cell requires power and ground.

For example, standard cells need connections to:

VDD

and:

VSS

The physical design must therefore provide a power network that reaches the standard-cell rows.

Without a proper PDN:

- Standard cells cannot receive power correctly
- Power connections may be incomplete
- IR drop may become excessive
- The physical design may fail technology requirements

The PDN therefore forms an important part of the physical implementation.


---

# 15. PDN Generation

The SKY130HD platform provides technology-specific PDN configuration.

The OpenROAD Flow Scripts use the platform configuration to create the power distribution network.

The PDN stage connects the power and ground network to the physical design.

The output is:

2_4_floorplan_pdn.odb

This database contains the design after:

- Initial floorplanning
- Macro handling
- Tapcell insertion
- PDN generation

The flow is:

2_3_floorplan_tapcell.odb
    |
    v
PDN Generation
    |
    v
2_4_floorplan_pdn.odb


---

# 16. Why PDN Is Created Before Placement

Power connections must exist as part of the physical implementation.

Standard cells require:

VDD

and:

VSS

connections.

The physical design flow therefore creates the power distribution network before the final placement and routing stages.

The overall flow becomes:

Floorplan
    |
    v
Macro Floorplan
    |
    v
Tapcell Insertion
    |
    v
PDN Generation
    |
    v
Placement


---

# 17. Floorplan Output Files

The floorplanning stage generated the following important files:

2_1_floorplan.odb

2_2_floorplan_macro.odb

2_2_floorplan_macro.tcl

2_3_floorplan_tapcell.odb

2_4_floorplan_pdn.odb

The timing constraint files include:

2_1_floorplan.sdc

2_floorplan.sdc

These files represent the physical design at different points during the floorplanning process.


---

# 18. Understanding ODB Files

The `.odb` extension represents an OpenDB database.

OpenDB is the database used by OpenROAD to store physical design information.

An ODB database can contain information about:

- Cells
- Nets
- Pins
- Die area
- Core area
- Placement
- Routing
- Power structures
- Technology information

The ODB files generated during the flow represent different physical-design states.

For example:

1_synth.odb

represents the design after synthesis.

2_1_floorplan.odb

represents the design after initial floorplanning.

2_3_floorplan_tapcell.odb

represents the design after tapcell insertion.

2_4_floorplan_pdn.odb

represents the design after PDN generation.

The ODB database is passed from one physical-design stage to the next.


---

# 19. Floorplan Report

The flow generated:

reports/2_floorplan_final.rpt

This report contains information about the final floorplan.

It provides information that can be used to inspect the physical design after floorplanning.

The report is included in the project repository as evidence of the completed floorplanning stage.

The report can be viewed using:

cat reports/2_floorplan_final.rpt

or:

less reports/2_floorplan_final.rpt


---

# 20. Floorplan Visualization

The floorplan can be inspected using OpenROAD's GUI.

The GUI allows the physical layout to be visually inspected.

The design can be viewed in terms of:

- Die boundary
- Core boundary
- Standard cells
- I/O pins
- Physical regions
- Power structures

This helps verify that the initial physical layout is reasonable before continuing to placement.

The final screenshots used in the project were generated later in the physical-design flow and are stored in:

screenshots/

Examples include:

final_placement.webp

final_routing.webp

final_congestion.webp

final_ir_drop.webp


---

# 21. Floorplanning Process Summary

The complete floorplanning process was:

1_synth.odb
    |
    v
Initial Floorplan
    |
    v
2_1_floorplan.odb
    |
    v
Macro Floorplan
    |
    v
2_2_floorplan_macro.odb
    |
    v
Tapcell Insertion
    |
    v
2_3_floorplan_tapcell.odb
    |
    v
PDN Generation
    |
    v
2_4_floorplan_pdn.odb
    |
    v
Placement


---

# 22. Floorplanning in the Complete ASIC Flow

The complete ASIC flow up to this point is:

RTL
    |
    | Verilog
    v
RTL Simulation
    |
    | Icarus Verilog + GTKWave
    v
Verified RTL
    |
    | Yosys
    v
Synthesis
    |
    | 1_synth.odb
    v
Floorplanning
    |
    | OpenROAD
    v
2_4_floorplan_pdn.odb
    |
    v
Placement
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
Final Reports
    |
    v
GDSII


---

# 23. Why Floorplanning Is Important

Floorplanning establishes the physical environment in which the entire chip will be implemented.

Poor floorplanning can lead to:

- High routing congestion
- Long signal paths
- Timing violations
- Power distribution problems
- Difficult placement
- Increased chip area

A good floorplan provides sufficient space for:

- Standard cells
- Routing
- Clock distribution
- Power distribution

The floorplan therefore directly affects the success of later physical-design stages.


---

# 24. Floorplanning Stage Summary

Tool:

OpenROAD

Input:

1_synth.odb

Technology:

SKY130HD

Top-level design:

mac_top

Target core utilization:

40%

Placement density:

70%

Main floorplan database:

2_4_floorplan_pdn.odb

Main report:

2_floorplan_final.rpt

Next stage:

Placement


---

# 25. Final Flow at the End of Floorplanning

At the end of floorplanning, the design has gone through:

1. RTL synthesis
2. Initial floorplanning
3. Macro floorplanning
4. Tapcell insertion
5. PDN generation

The design is now physically organized and ready for standard-cell placement.

The next stage is:

Placement
