# 10 - Troubleshooting and Errors

## 1. Purpose

This document records the problems encountered while implementing the MAC design through the complete RTL-to-GDS flow.

The project was implemented using:

- Windows
- WSL2
- Docker
- Icarus Verilog
- GTKWave
- Yosys
- OpenROAD
- SKY130 technology

The purpose of this document is to explain:

- What errors occurred
- Why they occurred
- How they were investigated
- What commands were used
- How the problems were resolved

This demonstrates that the project was actually executed and debugged rather than only being a theoretical flow.


---

# 2. Problem: Working Inside the Docker Container

The OpenROAD flow was executed inside a Docker container.

The container provided the environment required for:

- OpenROAD
- Yosys
- SKY130 PDK
- OpenROAD Flow Scripts

The initial environment was accessed through the Docker container.

The working directory was:

/OpenROAD-flow-scripts

The physical design flow directory was:

/OpenROAD-flow-scripts/flow


---

# 3. Entering the OpenROAD Flow Directory

Before running the physical design stages, the flow directory was entered using:

cd /OpenROAD-flow-scripts/flow

The flow scripts are located in this directory.

The directory contains:

- Makefile
- scripts/
- platforms/
- designs/
- results/
- reports/
- logs/


---

# 4. Loading the OpenROAD Environment

The OpenROAD environment was loaded using:

source ../env.sh

This sets up the environment variables required by the OpenROAD Flow Scripts.

This environment allows the flow to locate:

- OpenROAD
- Yosys
- Technology files
- Platform files
- Flow scripts
- Tool installations


---

# 5. Problem: vi Was Not Installed

While editing the OpenROAD configuration, the following command was attempted:

vi designs/mac/config.mk

The terminal returned:

bash: vi: command not found


---

# 6. Why vi Failed

The Docker container did not have the `vi` text editor installed.

This is common in minimal Docker images because they contain only the software required to run the main tools.

The absence of `vi` does not indicate a problem with OpenROAD.

It only means that the editor was not included in the container.


---

# 7. Solution: Using nano

The `nano` editor was used instead.

For example:

nano designs/mac/config.mk

Files could then be edited directly inside the container.

The same method was used for modifying OpenROAD flow scripts.


---

# 8. Problem: Understanding the Configuration

The design configuration file was:

designs/mac/config.mk

The configuration defines important parameters for the physical design flow.

The configuration contained:

export DESIGN_NAME = mac_top

This tells the flow that the top-level design is:

mac_top


---

# 9. Platform Configuration

The configuration contained:

export PLATFORM = sky130hd

This selects the SKY130 HD standard-cell platform.

The flow therefore uses the SKY130 HD technology files and standard-cell library.


---

# 10. Verilog Source Files

The configuration specified the RTL files:

export VERILOG_FILES = \
    $(DESIGN_HOME)/mac/src/mac_multiplier.v \
    $(DESIGN_HOME)/mac/src/pipeline_register.v \
    $(DESIGN_HOME)/mac/src/mac_top.v

These are the RTL files used by the design.

The top-level module is:

mac_top


---

# 11. SDC Constraints

The configuration contained:

export SDC_FILE = $(DESIGN_HOME)/mac/mac_top.sdc

This specifies the timing constraint file.

The SDC file contains constraints such as:

- Clock definition
- Clock period
- Input timing
- Output timing
- Timing relationships


---

# 12. Clock Port

The clock port was specified using:

export CLOCK_PORT = clk

This tells the flow that the main clock signal is:

clk


---

# 13. Clock Period

The clock period was configured as:

export CLOCK_PERIOD = 10.0

This corresponds to:

10 ns

The approximate clock frequency is:

100 MHz

because:

Frequency = 1 / Period

Therefore:

Frequency = 1 / 10 ns

Frequency = 100 MHz


---

# 14. Core Utilization

The configuration contained:

export CORE_UTILIZATION = 40

This specifies the target core utilization.

A value of 40 means that approximately 40% of the available core area is targeted for standard-cell utilization.

Lower utilization generally provides more physical space for:

- Routing
- Optimization
- Placement
- Timing closure


---

# 15. Placement Density

The configuration contained:

export PLACE_DENSITY = 0.70

This controls the placement density target.

A value of:

0.70

corresponds to approximately 70% placement density.


---

# 16. CTS Timing Repair

The configuration contained:

export SKIP_CTS_REPAIR_TIMING = 1

This was used to skip the CTS timing-repair step.

The purpose was to simplify the CTS flow for the project and allow the design to continue through the physical implementation stages.


---

# 17. Problem: Detailed Routing Failed

The first major physical-design error occurred during Detailed Routing.

The command used was:

make DESIGN_CONFIG=designs/mac/config.mk 5_2_route

The flow started:

Running detail_route.tcl, stage 5_2_route

The router then failed.


---

# 18. Detailed Routing Error

The error was:

[ERROR DRT-0623] OMP threading is not working.

The process then terminated with:

terminate called after throwing an instance of 'std::runtime_error'

The OpenROAD process received:

Signal 6 received


---

# 19. Meaning of OMP

OMP refers to:

OpenMP

OpenMP is used for parallel processing.

The detailed routing engine uses OpenMP-related functionality.

The error indicated that the detailed routing engine was unable to use its expected OpenMP threading behavior.


---

# 20. First Attempt to Fix OMP Error

The following environment variables were set:

export OMP_NUM_THREADS=1

export OMP_THREAD_LIMIT=1

The routing command was then executed again:

make DESIGN_CONFIG=designs/mac/config.mk 5_2_route


---

# 21. Result of First OMP Fix

The error remained:

[ERROR DRT-0623] OMP threading is not working.

Therefore, setting the environment variables alone did not solve the problem.


---

# 22. Checking OpenMP Library

The OpenROAD executable was checked using:

ldd /OpenROAD-flow-scripts/tools/install/OpenROAD/bin/openroad | grep gomp

The output was:

libgomp.so.1 => /lib/x86_64-linux-gnu/libgomp.so.1

This confirmed that OpenROAD was linked against the GNU OpenMP runtime library.


---

# 23. Inspecting the Detailed Routing Script

The detailed routing script was:

scripts/detail_route.tcl

The routing command was executed through:

log_cmd detailed_route {*}$all_args

The relevant section was inspected using:

sed -n '45,55p' scripts/detail_route.tcl


---

# 24. Forcing OpenROAD to Use One Thread

The following command was used:

sed -i '50i\  set_thread_count 1' scripts/detail_route.tcl

This inserted:

set_thread_count 1

before:

log_cmd detailed_route {*}$all_args


---

# 25. Checking the Modified Script

The modified section was checked using:

sed -n '45,55p' scripts/detail_route.tcl

The result showed:

set_thread_count 1

followed by:

log_cmd detailed_route {*}$all_args


---

# 26. Result After set_thread_count

The next routing attempt showed:

[INFO ORD-0030] Using 1 thread(s).

This confirmed that OpenROAD recognized the thread configuration.

The routing process still required further investigation because the detailed router initially continued to report the OMP threading problem.


---

# 27. Final Detailed Routing Success

After the routing configuration and runtime issue were resolved, the command:

make DESIGN_CONFIG=designs/mac/config.mk 5_2_route

completed successfully.

The routing stage took approximately:

4 minutes 22 seconds

The result was:

5_2_route.odb


---

# 28. Detailed Routing Result

The successful routing output was:

results/sky130hd/mac_top/base/5_2_route.odb

The design had successfully passed:

- Global routing
- Detailed routing


---

# 29. Checking Routing DRC

The routing DRC report was:

5_route_drc.rpt

It was checked using:

cat reports/sky130hd/mac_top/base/5_route_drc.rpt

The resulting report was empty.

The file size was:

0 bytes

This indicated that no DRC violations were reported in that report.


---

# 30. Problem: Incorrect Final Report Target

After completing detailed routing, an attempt was made to run:

make DESIGN_CONFIG=designs/mac/config.mk 6_report

The terminal returned:

make: *** No rule to make target '6_report'. Stop.


---

# 31. Why 6_report Failed

The Makefile was inspected using:

grep "^.*report" Makefile

The output showed that `6_report` is part of the final flow dependency chain.

The relevant section included:

finish: $(LOG_DIR)/6_report.log

This indicated that the final reporting stage is executed as part of the `finish` target.

Therefore, `6_report` should not be treated as an independent top-level Make target in this flow configuration.


---

# 32. Correct Final Command

The correct command was:

make DESIGN_CONFIG=designs/mac/config.mk finish

This executed the remaining final stages.


---

# 33. Final Finish Flow

The final command:

make DESIGN_CONFIG=designs/mac/config.mk finish

executed:

6_1_fill

6_1_merge

6_report


---

# 34. Final Flow Summary

The final flow summary showed:

5_2_route
5_3_fillcell
6_1_fill
6_1_merge
6_report

The flow completed successfully.


---

# 35. Final GDS Generated

The final GDS file was:

6_final.gds

The final output directory was:

results/sky130hd/mac_top/base/


---

# 36. Finding the GDS File

The GDS was located using:

ls ~/OpenROAD-flow-scripts/flow/results/sky130hd/mac_top/base

The output contained:

6_final.gds


---

# 37. Copying Results to Windows

The final project was organized on the Windows Desktop.

The WSL path used was:

/mnt/c/Users/user/Desktop/mac-rtl-to-gds-openroad/


The final results were copied into:

results/


---

# 38. Final Results Directory

The final results directory contained:

6_final.def
6_final.gds
6_final.odb
6_final.sdc
6_final.spef
6_final.v


---

# 39. Copying Reports

The physical-design reports were copied into:

reports/

The reports included:

2_floorplan_final.rpt
3_detailed_place.rpt
3_global_place.rpt
3_resizer.rpt
4_cts_final.rpt
5_global_route.rpt
5_route_drc.rpt
6_finish.rpt
drt_antennas.log
grt_antennas.log
synth_check.txt
synth_stat.txt


---

# 40. Copying Screenshots

The final physical-design visualizations were copied into:

screenshots/

The screenshots included:

final_all.webp
final_clocks.webp
final_congestion.webp
final_ir_drop.webp
final_placement.webp
final_routing.webp
final_worst_path.webp


---

# 41. Final Project Structure

The completed project was organized as:

mac-rtl-to-gds-openroad/

├── rtl/
├── tb/
├── constraints/
├── config/
├── results/
├── reports/
├── screenshots/
├── scripts/
├── docs/
└── README.md


---

# 42. Important Commands Used During Debugging

Enter flow directory:

cd /OpenROAD-flow-scripts/flow


Load environment:

source ../env.sh


Edit configuration:

nano designs/mac/config.mk


Edit routing script:

nano scripts/detail_route.tcl


Inspect routing script:

sed -n '45,55p' scripts/detail_route.tcl


Set OpenMP threads:

export OMP_NUM_THREADS=1

export OMP_THREAD_LIMIT=1


Check OpenMP library:

ldd /OpenROAD-flow-scripts/tools/install/OpenROAD/bin/openroad | grep gomp


Run detailed routing:

make DESIGN_CONFIG=designs/mac/config.mk 5_2_route


Run final flow:

make DESIGN_CONFIG=designs/mac/config.mk finish


Find GDS:

find ~/OpenROAD-flow-scripts/flow -name "6_final.gds"


Check final results:

ls -lh ~/OpenROAD-flow-scripts/flow/results/sky130hd/mac_top/base/


Copy files to Windows:

cp <source> /mnt/c/Users/user/Desktop/mac-rtl-to-gds-openroad/


---

# 43. Debugging Methodology

The troubleshooting process followed a systematic approach.

First:

1. Read the error message.

Second:

2. Identify the stage where the error occurred.

Third:

3. Check whether the previous stage completed successfully.

Fourth:

4. Inspect the relevant flow script.

Fifth:

5. Check the environment and dependencies.

Sixth:

6. Apply a controlled change.

Seventh:

7. Re-run only the failed stage instead of restarting the entire flow.

This is an important physical-design debugging methodology.


---

# 44. Why the Flow Was Not Restarted From RTL

When Detailed Routing failed, the earlier stages were already complete.

The following stages had successfully completed:

- Synthesis
- Floorplanning
- Placement
- CTS
- Global Routing

Therefore, it was unnecessary to restart from RTL.

The flow was resumed from:

5_2_route

This saved time and avoided repeating successful stages.


---

# 45. Understanding OpenROAD Flow Stages

The major stages of the project were:

RTL
    |
    v
Simulation
    |
    v
Synthesis
    |
    v
Floorplanning
    |
    v
Placement
    |
    v
CTS
    |
    v
Global Routing
    |
    v
Detailed Routing
    |
    v
Filler Cells
    |
    v
Final Merge
    |
    v
Final Report
    |
    v
GDSII


---

# 46. Main Errors Encountered

The main problems encountered during the project were:

1. Missing `vi` editor

2. OpenMP detailed-routing error

3. DRT-0623 threading failure

4. Need to inspect the OpenMP runtime

5. Need to modify the detailed-routing script

6. Incorrect use of `6_report` as a Make target

7. Understanding the `finish` target

8. Locating the final GDS file

9. Copying files from WSL to Windows

These problems were resolved during the implementation process.


---

# 47. Final Project Status

The complete physical design flow successfully completed.

The final GDSII file was:

6_final.gds

The design successfully progressed through:

RTL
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
Final Merge
    |
    v
GDSII Generation


---

# 48. Final Achievement

This project demonstrated the implementation of a complete open-source RTL-to-GDS flow.

The design was taken from RTL through:

- Simulation
- Logic synthesis
- Physical design
- Timing constraints
- Floorplanning
- Placement
- CTS
- Routing
- Physical verification
- Final layout generation

The final physical layout was successfully generated as:

6_final.gds


---

# 49. Key Learning Outcomes

Through this project, the following concepts were practiced:

- RTL-to-GDS flow
- Logic synthesis
- Standard-cell technology
- Timing constraints
- SDC
- Floorplanning
- Core utilization
- Placement density
- PDN generation
- Standard-cell placement
- Clock Tree Synthesis
- Global Routing
- Detailed Routing
- Design Rule Checking
- Antenna checking
- Filler-cell insertion
- Physical design databases
- DEF
- ODB
- SPEF
- GDSII
- Open-source ASIC tools
- Docker
- WSL2
- Physical-design debugging


---

# 50. Final Reproducibility

The project was documented so that another user can reproduce the flow.

The required environment is:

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
    v
SKY130
    |
    v
MAC RTL
    |
    v
GDSII


The repository contains:

- RTL source
- Testbench
- Constraints
- Configuration
- Scripts
- Reports
- Screenshots
- Final GDS
- Documentation

This allows the project to be used as a reproducible portfolio project demonstrating practical ASIC physical-design experience.
