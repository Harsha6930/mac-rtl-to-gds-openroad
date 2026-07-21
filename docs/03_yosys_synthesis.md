# 03 - Yosys RTL Synthesis

## 1. Purpose of Synthesis

RTL synthesis is the process of converting the behavioral RTL description into a gate-level representation that can be implemented physically.

The RTL design written in Verilog describes what the hardware should do.

Synthesis determines how that functionality can be implemented using standard cells available in the selected technology library.

The flow is:

RTL Verilog
    |
    v
Yosys
    |
    v
Synthesized Gate-Level Design
    |
    v
OpenROAD Physical Design

The synthesis stage was performed using Yosys through the OpenROAD Flow Scripts (ORFS) flow.

---

# 2. Why Yosys Was Used

Yosys is an open-source RTL synthesis framework.

It was used to convert the MAC RTL design into a synthesized representation that can be passed to the physical design flow.

Yosys performs operations such as:

- Reading Verilog RTL
- Elaborating the design hierarchy
- Converting RTL processes into logic
- Optimizing the logic
- Mapping logic to technology cells
- Producing a synthesized netlist

The synthesized design can then be used by OpenROAD for:

- Floorplanning
- Placement
- Clock Tree Synthesis
- Routing
- Final GDSII generation

---

# 3. Design Configuration

The design configuration file is:

config/config.mk

The original ORFS configuration was:

designs/mac/config.mk

The configuration used for this project contains:

export DESIGN_NAME = mac_top

export PLATFORM = sky130hd

export VERILOG_FILES = \
    $(DESIGN_HOME)/mac/src/mac_multiplier.v \
    $(DESIGN_HOME)/mac/src/pipeline_register.v \
    $(DESIGN_HOME)/mac/src/mac_top.v

export SDC_FILE = $(DESIGN_HOME)/mac/mac_top.sdc

export CLOCK_PORT = clk

export CLOCK_PERIOD = 10.0

export CORE_UTILIZATION = 40

export PLACE_DENSITY = 0.70

export SKIP_CTS_REPAIR_TIMING = 1

---

# 4. DESIGN_NAME

The configuration contains:

export DESIGN_NAME = mac_top

This specifies the top-level RTL module.

The top-level Verilog module is:

mac_top

The synthesis flow starts from this module and follows its instantiated submodules.

The hierarchy is:

mac_top
    |
    +-- mac_multiplier
    |
    +-- pipeline_register

The testbench is not included in the synthesis hierarchy.

---

# 5. PLATFORM

The configuration contains:

export PLATFORM = sky130hd

This selects the target physical design technology.

The selected platform is:

SKY130HD

The SKY130HD platform provides:

- Standard-cell libraries
- Technology LEF
- Cell LEF
- Liberty timing libraries
- RC extraction information
- Routing layer definitions
- Design rules

The synthesized design must ultimately be implemented using cells available in this technology.

---

# 6. RTL Source Files

The configuration specifies the RTL source files:

export VERILOG_FILES = \
    $(DESIGN_HOME)/mac/src/mac_multiplier.v \
    $(DESIGN_HOME)/mac/src/pipeline_register.v \
    $(DESIGN_HOME)/mac/src/mac_top.v

These are the design files used during synthesis.

The files are:

mac_multiplier.v

pipeline_register.v

mac_top.v

The testbench is not included.

This is because the testbench is only required for simulation.

---

# 7. SDC Timing Constraints

The configuration specifies:

export SDC_FILE = $(DESIGN_HOME)/mac/mac_top.sdc

The SDC file contains timing constraints for the design.

The SDC file tells the synthesis and physical design tools about the timing requirements of the design.

The clock port is:

clk

The clock period is:

10.0 ns

This corresponds to:

100 MHz

because:

Frequency = 1 / Period

Therefore:

Frequency = 1 / 10 ns

Frequency = 100 MHz

The timing constraints are important because synthesis and physical design tools optimize the implementation based on timing requirements.

---

# 8. Clock Port

The configuration contains:

export CLOCK_PORT = clk

This tells the flow which top-level port represents the clock.

The clock is used for:

- Timing analysis
- Sequential logic analysis
- Clock Tree Synthesis
- Timing optimization

The clock defined here must correspond to the clock used in the SDC constraints.

---

# 9. Clock Period

The configuration contains:

export CLOCK_PERIOD = 10.0

The clock period is:

10 ns

The target frequency is:

100 MHz

The synthesis and physical design flow attempts to produce an implementation capable of meeting the specified timing constraints.

---

# 10. Core Utilization

The configuration contains:

export CORE_UTILIZATION = 40

This specifies the target core utilization.

A value of 40 means that approximately 40% of the available core area is targeted for standard-cell placement.

The remaining space provides room for:

- Routing
- Clock networks
- Power distribution
- Signal connections
- Physical implementation requirements

If utilization is too high, routing congestion can increase.

If utilization is too low, the design occupies a larger physical area.

---

# 11. Placement Density

The configuration contains:

export PLACE_DENSITY = 0.70

This specifies the target placement density.

The placement density affects how tightly cells are packed during placement.

A higher density generally results in a more compact design but can increase routing congestion.

A lower density provides more whitespace for routing but can increase the physical area.

---

# 12. CTS Timing Repair

The configuration contains:

export SKIP_CTS_REPAIR_TIMING = 1

This controls timing repair behavior during Clock Tree Synthesis.

For this project, CTS timing repair was skipped.

The purpose was to allow the flow to proceed without performing additional CTS timing repair operations.

---

# 13. Running Synthesis

The OpenROAD Flow Scripts environment was entered using:

cd /OpenROAD-flow-scripts/flow

The OpenROAD environment was loaded using:

source ../env.sh

The synthesis stage was executed using:

make DESIGN_CONFIG=designs/mac/config.mk synth

The configuration file tells ORFS which design to process.

The command can be understood as:

make
    |
    +-- DESIGN_CONFIG=designs/mac/config.mk
    |
    +-- synth

The `synth` target starts the synthesis stage.

---

# 14. What Happens During Synthesis

The synthesis process can be represented as:

mac_top.v
mac_multiplier.v
pipeline_register.v
        |
        v
Yosys
        |
        v
RTL Elaboration
        |
        v
Logic Optimization
        |
        v
Technology Mapping
        |
        v
Synthesized Netlist
        |
        v
OpenROAD Database

The RTL is first read and elaborated.

The design hierarchy is resolved.

The logic is optimized.

The logic is mapped to cells available in the target technology.

The resulting synthesized design is passed into the OpenROAD physical design flow.

---

# 15. Yosys Canonicalization

The synthesis flow generated:

1_1_yosys_canonicalize.rtlil

RTLIL stands for RTL Intermediate Language.

This is an intermediate representation used by Yosys.

The purpose of canonicalization is to convert the original RTL into a normalized internal representation that can be processed by the synthesis flow.

The file:

1_1_yosys_canonicalize.rtlil

is therefore an intermediate synthesis artifact.

It is not the final hardware layout.

---

# 16. Synthesized Verilog

The synthesis flow generated:

1_2_yosys.v

This is the synthesized Verilog representation generated during the Yosys synthesis stage.

The original RTL describes the design at a higher abstraction level.

The synthesized Verilog represents the design after synthesis and logic transformation.

It is closer to the actual hardware implementation that will be physically placed and routed.

---

# 17. Synthesized SDC

The flow generated:

1_2_yosys.sdc

This file contains timing constraints associated with the synthesized design.

The constraints are used by later stages of the physical design flow.

Timing information is required throughout the flow because placement and routing can affect the delay of signals.

---

# 18. OpenROAD Database

The synthesis stage generated:

1_synth.odb

ODB stands for OpenDB database.

This is the OpenROAD database representation of the design.

The ODB contains physical design information that can be used by OpenROAD.

At this point, the design has been synthesized and prepared for physical implementation.

The database is then passed to the floorplanning stage.

---

# 19. Synthesized Design SDC

The flow also generated:

1_synth.sdc

This contains timing constraints associated with the synthesized design database.

It allows timing constraints to be carried into subsequent physical implementation stages.

---

# 20. Synthesis Reports

The synthesis stage produced reports including:

reports/synth_stat.txt

reports/synth_check.txt

These reports provide information about the synthesized design.

The synthesis statistics report provides information about the resulting synthesized logic.

The synthesis check report provides information about potential synthesis issues.

These reports are useful as evidence that the synthesis stage completed successfully.

---

# 21. Synthesis Output Summary

The main synthesis outputs were:

1_1_yosys_canonicalize.rtlil

1_2_yosys.v

1_2_yosys.sdc

1_synth.odb

1_synth.sdc

The reports included:

synth_stat.txt

synth_check.txt

---

# 22. Why Synthesis Is Required Before Floorplanning

OpenROAD cannot directly floorplan arbitrary behavioral RTL.

The physical design flow needs a synthesized hardware representation.

Therefore:

RTL
    |
    | Yosys synthesis
    v
Gate-level synthesized design
    |
    | OpenROAD
    v
Floorplan
    |
    v
Placement
    |
    v
CTS
    |
    v
Routing
    |
    v
GDSII

The synthesis stage is therefore the bridge between RTL design and physical design.

---

# 23. Synthesis Stage Summary

Tool used:

Yosys

Input:

RTL Verilog

Configuration:

config/config.mk

Timing constraints:

constraints/mac_top.sdc

Technology:

SKY130HD

Top module:

mac_top

Clock:

clk

Clock period:

10 ns

Target frequency:

100 MHz

Main output:

1_synth.odb

Synthesized netlist:

1_2_yosys.v

Next stage:

Floorplanning
