# 01 - Environment Setup

This document describes the complete software environment used for the RTL-to-GDSII implementation of the MAC (Multiply-Accumulate) design.

The physical design flow was performed using open-source EDA tools on a Windows system using WSL2 and Docker.

---

# 1. System Architecture

The complete environment used for this project was:

Windows
    |
    v
WSL2 (Ubuntu)
    |
    v
Docker
    |
    v
OpenROAD Flow Scripts
    |
    v
SKY130HD Technology
    |
    v
RTL-to-GDSII Flow

---

# 2. Windows

The host operating system was Microsoft Windows.

Windows was used as the main operating system, while Linux-based tools were executed through WSL2.

The project files were stored on the Windows filesystem and accessed from WSL using the `/mnt/c/` mount.

The project directory on Windows was:

C:\Users\user\Desktop\mac-rtl-to-gds-openroad

The same directory was accessible from WSL as:

/mnt/c/Users/user/Desktop/mac-rtl-to-gds-openroad

---

# 3. WSL2

WSL2 (Windows Subsystem for Linux 2) was used to provide a Linux environment on the Windows system.

The OpenROAD Flow Scripts repository was stored in the WSL home directory:

~/OpenROAD-flow-scripts

The OpenROAD Flow Scripts flow directory was:

~/OpenROAD-flow-scripts/flow

WSL allowed Linux-based EDA tools and scripts to be used directly from the Windows system.

---

# 4. Docker

Docker was used to provide a controlled environment for running the OpenROAD Flow Scripts flow.

The Docker image used was:

openroad/orfs:latest

The Docker container was started using:

docker run --rm -it \
  --cpus=1 \
  -v ~/OpenROAD-flow-scripts:/OpenROAD-flow-scripts \
  openroad/orfs:latest \
  bash

## Explanation

### --rm

Automatically removes the Docker container after it exits.

### -it

Starts an interactive terminal session inside the container.

### --cpus=1

Limits the Docker container to one CPU core.

This was used because the detailed routing stage encountered an OpenMP threading issue when running in the Docker environment.

### -v

The volume mapping:

~/OpenROAD-flow-scripts:/OpenROAD-flow-scripts

maps the OpenROAD Flow Scripts directory from WSL into the Docker container.

This allows the same OpenROAD Flow Scripts source tree and generated files to be accessed inside the container.

### openroad/orfs:latest

This is the OpenROAD Flow Scripts Docker image containing the required OpenROAD-based flow environment.

### bash

Starts a Bash shell inside the Docker container.

---

# 5. Entering the OpenROAD Flow Directory

After starting the Docker container, the OpenROAD Flow Scripts flow directory was entered using:

cd /OpenROAD-flow-scripts/flow

---

# 6. Loading the OpenROAD Environment

The OpenROAD environment was initialized using:

source ../env.sh

This sets up the required environment variables and OpenROAD tool paths.

The OpenROAD environment was verified using:

echo $OPENROAD

The environment reported the OpenROAD installation path.

---

# 7. Design Configuration

The design was executed using the OpenROAD Flow Scripts design configuration:

designs/mac/config.mk

The design configuration was passed to the flow using:

make DESIGN_CONFIG=designs/mac/config.mk <stage>

For example, synthesis was executed using:

make DESIGN_CONFIG=designs/mac/config.mk synth

The same configuration was used for the subsequent physical design stages.

---

# 8. Technology Platform

The selected technology platform was:

sky130hd

This is the SKY130 high-density standard-cell platform.

The flow uses the SKY130 standard-cell libraries and technology information required for physical implementation.

---

# 9. Design

The design implemented in this project was a MAC (Multiply-Accumulate) block.

The RTL source files were:

rtl/mac_top.v
rtl/mac_multiplier.v
rtl/pipeline_register.v

The RTL testbench was:

tb/mac_tb.v

The top-level design module was:

mac_top

---

# 10. Timing Constraints

The design timing constraints were defined in:

constraints/mac_top.sdc

The SDC file defines timing information required by synthesis and physical design tools.

The clock port used by the design was:

clk

The clock period configured for the design was:

10.0 ns

This corresponds to a target clock frequency of:

100 MHz

---

# 11. Physical Design Configuration

The main configuration parameters used for the physical design were:

DESIGN_NAME = mac_top

PLATFORM = sky130hd

CLOCK_PORT = clk

CLOCK_PERIOD = 10.0

CORE_UTILIZATION = 40

PLACE_DENSITY = 0.70

The core utilization defines the approximate percentage of the core area occupied by standard cells.

The placement density controls the target density used during placement.

---

# 12. OpenMP / Thread Configuration

During detailed routing, OpenROAD initially produced the following error:

[ERROR DRT-0623] OMP threading is not working.

The detailed routing process terminated with:

what(): DRT-0623

The environment variables were configured to restrict OpenMP execution:

export OMP_NUM_THREADS=1

export OMP_THREAD_LIMIT=1

The detailed routing script was also modified to explicitly set the OpenROAD thread count:

set_thread_count 1

The modified section of:

scripts/detail_route.tcl

contained:

set_thread_count 1
log_cmd detailed_route {*}$all_args

After this change, OpenROAD reported:

[INFO ORD-0030] Using 1 thread(s).

The detailed routing stage then completed successfully.

---

# 13. Main Tools Used

The project used the following tools:

## Icarus Verilog

Used for RTL simulation.

## GTKWave

Used to view RTL simulation waveforms.

## Yosys

Used for RTL logic synthesis.

## OpenROAD

Used for physical design implementation.

OpenROAD was used for:

- Floorplanning
- Placement
- Clock Tree Synthesis
- Global Routing
- Detailed Routing
- Filler Cell insertion
- Physical design analysis
- Final layout generation

## OpenROAD Flow Scripts

Used to automate the complete RTL-to-GDSII flow.

## SKY130HD

Used as the target open-source standard-cell technology platform.

## Docker

Used to provide a reproducible OpenROAD Flow Scripts environment.

## WSL2

Used to run the Linux-based EDA environment on Windows.

---

# 14. Complete RTL-to-GDSII Flow

The complete flow used in this project was:

RTL Design
    |
    v
RTL Simulation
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
Global Routing
    |
    v
Detailed Routing
    |
    v
Filler Cell Insertion
    |
    v
Final Reporting
    |
    v
GDSII Generation

The final GDSII output was:

results/6_final.gds

---

# 15. Project Directory

The final project repository is organized as:

mac-rtl-to-gds-openroad/
│
├── config/
├── constraints/
├── docs/
├── reports/
├── results/
├── rtl/
├── scripts/
├── screenshots/
└── tb/

The RTL, timing constraints, configuration, physical design reports, final layout files, and screenshots are included to make the project reproducible and verifiable.
