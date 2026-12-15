`timescale 1ns/1ps

module matrix3x3_fpga_top #(
    parameter int DEBOUNCE_CYCLES = 4
) (
    input  logic       clk,
    input  logic       rst_n,        // Active-low reset
    input  logic       move_btn_raw, // Raw (possibly bouncy) button input
    input  logic       place1_btn_raw,
    input  logic       clear_btn_raw,
    output logic [3:0] cursor_idx,
    output logic [8:0] led_state
);

    logic move_pulse;
    logic place1_pulse;
    logic clear_pulse;

    // Reusable debouncer + 1-clock pulse generator
    btn_debounce_pulse #(.DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)) u_db_move (
        .clk      (clk),
        .rst_n    (rst_n),
        .noisy_in (move_btn_raw),
        .pulse_out(move_pulse)
    );

    btn_debounce_pulse #(.DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)) u_db_place1 (
        .clk      (clk),
        .rst_n    (rst_n),
        .noisy_in (place1_btn_raw),
        .pulse_out(place1_pulse)
    );

    btn_debounce_pulse #(.DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)) u_db_clear (
        .clk      (clk),
        .rst_n    (rst_n),
        .noisy_in (clear_btn_raw),
        .pulse_out(clear_pulse)
    );

    // Portable core stays unmodified
    matrix3x3_latch_core u_core (
        .clk         (clk),
        .rst_n       (rst_n),
        .move_pulse  (move_pulse),
        .place1_pulse(place1_pulse),
        .clear_pulse (clear_pulse),
        .cursor_idx  (cursor_idx),
        .led_state   (led_state)
    );

endmodule


