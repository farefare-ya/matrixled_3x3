###############################################################################
# Created by write_sdc
###############################################################################
current_design matrix3x3_latch_core
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 10.0000 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty 0.2500 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {clear_pulse}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {move_pulse}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {place1_pulse}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rst_n}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {cursor_idx[0]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {cursor_idx[1]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {cursor_idx[2]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {cursor_idx[3]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[0]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[1]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[2]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[3]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[4]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[5]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[6]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[7]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {led_state[8]}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {cursor_idx[3]}]
set_load -pin_load 0.0334 [get_ports {cursor_idx[2]}]
set_load -pin_load 0.0334 [get_ports {cursor_idx[1]}]
set_load -pin_load 0.0334 [get_ports {cursor_idx[0]}]
set_load -pin_load 0.0334 [get_ports {led_state[8]}]
set_load -pin_load 0.0334 [get_ports {led_state[7]}]
set_load -pin_load 0.0334 [get_ports {led_state[6]}]
set_load -pin_load 0.0334 [get_ports {led_state[5]}]
set_load -pin_load 0.0334 [get_ports {led_state[4]}]
set_load -pin_load 0.0334 [get_ports {led_state[3]}]
set_load -pin_load 0.0334 [get_ports {led_state[2]}]
set_load -pin_load 0.0334 [get_ports {led_state[1]}]
set_load -pin_load 0.0334 [get_ports {led_state[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clear_pulse}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clk}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {move_pulse}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {place1_pulse}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_n}]
set_timing_derate -early 0.9500
set_timing_derate -late 1.0500
###############################################################################
# Design Rules
###############################################################################
set_max_transition 0.7500 [current_design]
set_max_capacitance 0.2000 [current_design]
set_max_fanout 10.0000 [current_design]
