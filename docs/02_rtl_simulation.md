# 02 - RTL Simulation

## 1. Purpose

Before starting synthesis and physical design, the MAC design was verified at RTL level.

RTL simulation checks the functional behavior of the Verilog design before it is converted into a gate-level netlist.

The RTL simulation was performed using:

- Icarus Verilog
- GTKWave

The simulation testbench was:

tb/mac_tb.v

---

# 2. RTL Source Files

The MAC design consists of the following RTL files:

rtl/mac_top.v
rtl/mac_multiplier.v
rtl/pipeline_register.v

The top-level module is:

mac_top

The supporting RTL modules are:

mac_multiplier
pipeline_register

The RTL files are compiled together with the testbench.

---

# 3. Testbench

The RTL testbench is:

tb/mac_tb.v

The testbench is responsible for:

- Generating the clock
- Applying reset
- Applying input stimulus
- Providing input data
- Checking the behavior of the MAC design
- Generating waveform output for debugging

The testbench does not become part of the synthesized hardware.

It is used only for simulation and verification.

---

# 4. Icarus Verilog

Icarus Verilog was used as the Verilog simulator.

The general compilation flow is:

Verilog RTL
    +
Testbench
    |
    v
Icarus Verilog
    |
    v
Simulation executable
    |
    v
VCD waveform

The RTL files and testbench are compiled together.

The typical command structure is:

iverilog -o mac_sim \
    rtl/mac_multiplier.v \
    rtl/pipeline_register.v \
    rtl/mac_top.v \
    tb/mac_tb.v

The output executable is:

mac_sim

---

# 5. Running the Simulation

The compiled simulation is executed using:

vvp mac_sim

During simulation, the testbench generates a waveform file.

The waveform file is typically:

mac_tb.vcd

The VCD file contains signal transitions generated during the simulation.

---

# 6. Viewing Waveforms

GTKWave was used to view the generated VCD waveform.

The waveform can be opened using:

gtkwave mac_tb.vcd

GTKWave allows the internal and external signals of the design to be inspected over simulation time.

Important signals can be added to the waveform viewer to verify:

- Clock
- Reset
- Inputs
- Outputs
- Pipeline signals
- MAC operation

---

# 7. RTL Simulation Flow

The complete RTL simulation process is:

mac_multiplier.v
        |
pipeline_register.v
        |
mac_top.v
        |
mac_tb.v
        |
        v
Icarus Verilog
        |
        v
mac_sim
        |
        v
vvp
        |
        v
mac_tb.vcd
        |
        v
GTKWave

---

# 8. Why RTL Simulation Was Performed

RTL simulation was performed before synthesis because synthesis changes the representation of the design.

The RTL description is converted into a gate-level implementation during synthesis.

Therefore, verifying the RTL first helps ensure that the design functionality is correct before proceeding to physical implementation.

The physical design flow cannot correct functional errors in the original RTL.

The flow used was:

RTL Verification
    |
    v
Synthesis
    |
    v
Physical Design
    |
    v
GDSII

---

# 9. Simulation vs Synthesis

The testbench is used only for simulation.

The following files are used for simulation:

rtl/mac_multiplier.v
rtl/pipeline_register.v
rtl/mac_top.v
tb/mac_tb.v

The testbench:

tb/mac_tb.v

is not synthesized into hardware.

The physical design flow uses only the design RTL:

rtl/mac_multiplier.v
rtl/pipeline_register.v
rtl/mac_top.v

---

# 10. Output

The successful RTL simulation confirmed that the design could proceed to the synthesis stage.

The next stage of the project was:

Yosys RTL Synthesis
