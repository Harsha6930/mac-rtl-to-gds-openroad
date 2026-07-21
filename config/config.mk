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
