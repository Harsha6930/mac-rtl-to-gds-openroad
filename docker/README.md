# Docker Environment Setup

This document explains how the ASIC RTL-to-GDSII flow was executed using Docker, WSL2, and OpenROAD Flow Scripts.

The purpose of using Docker is to provide a reproducible Linux-based environment containing the required open-source EDA tools and dependencies.

---

# 1. Environment Architecture

The complete development environment was:

    Windows
       |
       v
    WSL2
       |
       v
    Docker
       |
       v
    OpenROAD Flow Scripts
       |
       +------------------+
       |                  |
       v                  v
     Yosys             OpenROAD
       |                  |
       +--------+---------+
                |
                v
             SKY130
                |
                v
             GDSII

Windows was used as the host operating system.

WSL2 provided the Linux environment.

Docker provided the containerized EDA environment.

OpenROAD Flow Scripts provided the RTL-to-GDSII implementation flow.

Yosys was used for logic synthesis.

OpenROAD was used for physical design.

The SKY130 technology platform was used for physical implementation.

---

# 2. Required Software

The following software is required on the host system:

- Windows 10 or Windows 11
- WSL2
- Ubuntu under WSL2
- Docker Desktop
- Git

The project itself uses:

- Icarus Verilog
- GTKWave
- Yosys
- OpenROAD
- SKY130 PDK
- OpenROAD Flow Scripts
- GNU Make
- Tcl

The OpenROAD and Yosys tools are provided by the OpenROAD Flow Scripts environment/container used for this project.

---

# 3. WSL2

WSL2 provides a Linux environment inside Windows.

The project was executed from Ubuntu running under WSL2.

The project repository was stored on the Windows Desktop and accessed from WSL2 through:

    /mnt/c/Users/user/Desktop/

The project directory was:

    /mnt/c/Users/user/Desktop/mac-rtl-to-gds-openroad

From WSL2:

    cd /mnt/c/Users/user/Desktop/mac-rtl-to-gds-openroad

---

# 4. Docker

Docker was used to run the ASIC EDA environment inside a Linux container.

The container provides a controlled environment containing the tools required for the OpenROAD flow.

The purpose of Docker is to avoid depending on the exact host Linux installation.

This makes the EDA environment more consistent across different machines.

---

# 5. OpenROAD Flow Scripts

The OpenROAD Flow Scripts repository was used as the main RTL-to-GDSII flow infrastructure.

Inside the container, the OpenROAD Flow Scripts installation was located at:

    /OpenROAD-flow-scripts

The flow directory was:

    /OpenROAD-flow-scripts/flow

The project was executed from:

    /OpenROAD-flow-scripts/flow

The OpenROAD Flow Scripts directory contains the main Makefile used to execute the different stages of the ASIC implementation flow.

---

# 6. Project Integration

The MAC project was integrated into the OpenROAD Flow Scripts directory structure.

The project configuration was placed under:

    designs/mac/

The configuration used by the flow was:

    designs/mac/config.mk

The timing constraint file was:

    designs/mac/mac_top.sdc

The RTL source files were:

    designs/mac/src/mac_top.v
    designs/mac/src/mac_multiplier.v
    designs/mac/src/pipeline_register.v

The OpenROAD flow was then executed using:

    make DESIGN_CONFIG=designs/mac/config.mk <target>

---

# 7. Design Configuration

The main OpenROAD configuration file was:

    designs/mac/config.mk

The configuration defined:

    DESIGN_NAME
    PLATFORM
    VERILOG_FILES
    SDC_FILE
    CLOCK_PORT
    CLOCK_PERIOD
    CORE_UTILIZATION
    PLACE_DENSITY
    SKIP_CTS_REPAIR_TIMING

The design configuration used:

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

The design was therefore implemented using:

    Design: mac_top
    Platform: sky130hd
    Clock: clk
    Clock period: 10 ns
    Target frequency: approximately 100 MHz
    Core utilization: 40%
    Placement density: 70%

---

# 8. Docker Image

The OpenROAD Flow Scripts Docker environment used for this project was:

    openroad/orfs:latest

The Docker image can be verified using:

    docker images

The expected image is:

    openroad/orfs    latest

The image used during development was identified locally as:

    IMAGE: openroad/orfs:latest

    IMAGE ID: 05eec13a76cd

The image ID may change if the image is updated or re-pulled.

For maximum reproducibility, the Docker image digest should also
be recorded when publishing the final repository.

---

# 9. Pulling the OpenROAD Docker Image

Install and start Docker Desktop.

Open WSL2 Ubuntu and run:

    docker pull openroad/orfs:latest

Verify the downloaded image:

    docker images

The expected image should contain:

    openroad/orfs    latest

---

# 10. Starting the OpenROAD Container

The OpenROAD Flow Scripts environment can be started using:

    docker run -it openroad/orfs:latest

This opens an interactive shell inside the Docker container.

After entering the container, verify the OpenROAD Flow Scripts
installation:

    ls /OpenROAD-flow-scripts

The main flow directory is:

    /OpenROAD-flow-scripts/flow

Enter the flow directory:

    cd /OpenROAD-flow-scripts/flow

---

# 11. Verifying the Environment

After entering the container, verify the OpenROAD Flow Scripts installation:

    ls /OpenROAD-flow-scripts

Verify the flow directory:

    ls /OpenROAD-flow-scripts/flow

Move into the flow directory:

    cd /OpenROAD-flow-scripts/flow

Verify the Makefile:

    ls -l Makefile

Verify the OpenROAD executable:

    which openroad

Verify the Yosys executable:

    which yosys

Verify the installed OpenROAD version:

    openroad -version

Verify the installed Yosys version:

    yosys --version

---

# 12. RTL Simulation

RTL simulation can be performed separately from the OpenROAD container using Icarus Verilog.

The RTL files are:

    rtl/mac_top.v
    rtl/mac_multiplier.v
    rtl/pipeline_register.v

The testbench is:

    tb/mac_tb.v

The RTL simulation flow is documented in:

    docs/02_rtl_simulation.md

The simulation script is:

    scripts/01_rtl_simulation.sh

---

# 13. ASIC Flow Execution

The physical design stages are executed using OpenROAD Flow Scripts.

The main command structure is:

    make DESIGN_CONFIG=designs/mac/config.mk <target>

The stages are:

    1_synth
        |
        v
    2_1_floorplan
        |
        v
    2_2_floorplan_macro
        |
        v
    2_3_floorplan_tapcell
        |
        v
    2_4_floorplan_pdn
        |
        v
    3_1_place_gp_skip_io
        |
        v
    3_2_place_iop
        |
        v
    3_3_place_gp
        |
        v
    3_4_place_resized
        |
        v
    3_5_place_dp
        |
        v
    4_1_cts
        |
        v
    5_1_grt
        |
        v
    5_2_route
        |
        v
    5_3_fillcell
        |
        v
    6_1_fill
        |
        v
    6_1_merge
        |
        v
    6_report
        |
        v
    6_final.gds

---

# 14. Running Individual Stages

The project repository contains scripts for each major stage.

Run the scripts from the project root.

Example:

    ./scripts/01_rtl_simulation.sh

Synthesis:

    ./scripts/02_synthesis.sh

Floorplanning:

    ./scripts/03_floorplan.sh

Placement:

    ./scripts/04_placement.sh

Clock Tree Synthesis:

    ./scripts/05_cts.sh

Global Routing:

    ./scripts/06_global_route.sh

Detailed Routing:

    ./scripts/07_detailed_route.sh

Final GDSII generation:

    ./scripts/08_final_gds.sh

The scripts provide a documented sequence for reproducing the implementation flow.

---

# 15. Running the Complete Final Flow

The OpenROAD Flow Scripts final target can be executed using:

    cd /OpenROAD-flow-scripts/flow

    make DESIGN_CONFIG=designs/mac/config.mk finish

The finish target executes the remaining final implementation stages and generates the final physical design outputs.

The main final output is:

    results/sky130hd/mac_top/base/6_final.gds

---

# 16. Detailed Routing OpenMP Issue

During detailed routing, the following error was encountered:

    [ERROR DRT-0623] OMP threading is not working.

The issue was related to OpenMP threading used by the detailed router.

The OpenROAD executable was checked using:

    ldd /OpenROAD-flow-scripts/tools/install/OpenROAD/bin/openroad | grep gomp

The output showed:

    libgomp.so.1

This confirmed that GNU OpenMP was being used.

The environment was configured to limit OpenMP to one thread:

    export OMP_NUM_THREADS=1
    export OMP_THREAD_LIMIT=1

The detailed routing configuration was also adjusted to use one routing thread.

The router subsequently reported:

    [INFO ORD-0030] Using 1 thread(s).

The detailed routing stage then completed successfully.

The resulting database was:

    5_2_route.odb

The detailed routing report was:

    5_route_drc.rpt

The corresponding project script is:

    scripts/07_detailed_route.sh

---

# 17. Final Output

After completing the physical design flow, the final files were copied into the project repository.

The final outputs are:

    results/6_final.gds
    results/6_final.def
    results/6_final.odb
    results/6_final.sdc
    results/6_final.spef
    results/6_final.v

The primary ASIC physical layout is:

    results/6_final.gds

---

# 18. Reproducing the Project

To reproduce the project:

    1. Install Windows.
    2. Install WSL2.
    3. Install Ubuntu under WSL2.
    4. Install Docker Desktop.
    5. Clone this repository.
    6. Start the OpenROAD Flow Scripts Docker environment.
    7. Mount the project repository into the container.
    8. Enter the container.
    9. Verify OpenROAD and Yosys.
    10. Copy or integrate the project files into the OpenROAD Flow Scripts design directory.
    11. Run RTL simulation.
    12. Run synthesis.
    13. Run floorplanning.
    14. Run placement.
    15. Run CTS.
    16. Run global routing.
    17. Run detailed routing.
    18. Run the final flow.
    19. Locate 6_final.gds.
    20. Copy the final GDSII file into the project results directory.

The final output should be:

    results/6_final.gds

---

# 19. Project Evidence

The repository preserves the implementation evidence required to verify the flow.

The repository contains:

    rtl/
        RTL source code

    tb/
        RTL testbench

    constraints/
        Timing constraints

    config/
        OpenROAD configuration

    scripts/
        Flow automation scripts

    docs/
        Detailed documentation

    reports/
        Synthesis and physical design reports

    screenshots/
        Physical design visualizations

    results/
        Final physical design outputs

---

# 20. Important Note

The exact Docker image name and version used for the original run should be recorded in this document before publishing the repository.

The recommended information to record is:

    Docker image:
    <IMAGE NAME>

    Docker image tag:
    <TAG>

    OpenROAD version:
    <VERSION>

    OpenROAD Flow Scripts version/commit:
    <COMMIT>

    SKY130 PDK version:
    <VERSION>

Recording these versions ensures that the project can be reproduced using the same tool environment.
