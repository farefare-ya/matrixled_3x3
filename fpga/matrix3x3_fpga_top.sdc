# Primary 50 MHz board clock (20.0 ns period)
create_clock -name clk -period 20.000 [get_ports {clk}]

# Constrain input/output delays relative to clk
derive_clock_uncertainty
set_input_delay  -clock clk -max 2.0 [get_ports {rst_n move_btn_raw place1_btn_raw clear_btn_raw}]
set_input_delay  -clock clk -min 0.5 [get_ports {rst_n move_btn_raw place1_btn_raw clear_btn_raw}]
set_output_delay -clock clk -max 2.0 [get_ports {cursor_idx[*] led_state[*]}]
set_output_delay -clock clk -min 0.5 [get_ports {cursor_idx[*] led_state[*]}]