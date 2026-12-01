
#========================================
# SDC for T Flip-Flop
#========================================

# Clock definition
create_clock -name clk -period 10 [get_ports clk]

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks clk]

# Clock transition
set_clock_transition 0.1 [get_clocks clk]

# Input delay
set_input_delay 2 -clock clk [get_ports t]

# Reset constraints
set_input_transition 0.1 [get_ports rst]

# Output delay
set_output_delay 2 -clock clk [get_ports q]

# Input transition
set_input_transition 0.1 [get_ports t]

# Output load
set_load 0.05 [get_ports q]

#========================================
# End of SDC
#========================================
