create_clock -name clk -period 10.0 [get_ports clk]

set_input_delay 0.5 -clock clk [get_ports {a[*] b[*]}]

set_output_delay 0.5 -clock clk [get_ports result]

