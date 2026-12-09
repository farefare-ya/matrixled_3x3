onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_matrix3x3_latch_core/clk
add wave -noupdate /tb_matrix3x3_latch_core/rst_n
add wave -noupdate /tb_matrix3x3_latch_core/move_pulse
add wave -noupdate /tb_matrix3x3_latch_core/place1_pulse
add wave -noupdate /tb_matrix3x3_latch_core/clear_pulse
add wave -noupdate /tb_matrix3x3_latch_core/cursor_idx
add wave -noupdate /tb_matrix3x3_latch_core/led_state
add wave -noupdate /tb_matrix3x3_latch_core/exp_cursor
add wave -noupdate /tb_matrix3x3_latch_core/exp_led
add wave -noupdate /tb_matrix3x3_latch_core/error_count
add wave -noupdate /tb_matrix3x3_latch_core/seen_s_idle
add wave -noupdate /tb_matrix3x3_latch_core/seen_s_move
add wave -noupdate /tb_matrix3x3_latch_core/seen_s_latch1
add wave -noupdate /tb_matrix3x3_latch_core/seen_s_clear
add wave -noupdate /tb_matrix3x3_latch_core/#anonblk#177357749#141#4#/#ublk#177357749#141/op
add wave -noupdate /tb_matrix3x3_latch_core/dut/clk
add wave -noupdate /tb_matrix3x3_latch_core/dut/rst_n
add wave -noupdate /tb_matrix3x3_latch_core/dut/move_pulse
add wave -noupdate /tb_matrix3x3_latch_core/dut/place1_pulse
add wave -noupdate /tb_matrix3x3_latch_core/dut/clear_pulse
add wave -noupdate /tb_matrix3x3_latch_core/dut/cursor_idx
add wave -noupdate /tb_matrix3x3_latch_core/dut/led_state
add wave -noupdate /tb_matrix3x3_latch_core/dut/state_q
add wave -noupdate /tb_matrix3x3_latch_core/dut/state_d
add wave -noupdate /tb_matrix3x3_latch_core/dut/cursor_q
add wave -noupdate /tb_matrix3x3_latch_core/dut/cursor_d
add wave -noupdate /tb_matrix3x3_latch_core/dut/led_q
add wave -noupdate /tb_matrix3x3_latch_core/dut/led_d
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {652943 ps}
