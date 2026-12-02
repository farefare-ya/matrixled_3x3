`timescale 1ns/1ps

module matrix3x3_latch_core (
    input  logic       clk,
    input  logic       rst_n,       // Active-low synchronous reset
    input  logic       move_pulse,  // 1-cycle pulse to move selection (0..8)
    input  logic       place1_pulse,// 1-cycle pulse to latch '1' at current cursor
    input  logic       clear_pulse, // 1-cycle pulse to clear all LEDs to '0'
    output logic [3:0] cursor_idx,  // Currently selected LED (0..8)
    output logic [8:0] led_state    // Latched 3x3 LED states (0=off, 1=on)
);

    // 4-state enum FSM as required by the project specification
    typedef enum logic [1:0] {
        S_IDLE    = 2'd0,
        S_MOVE    = 2'd1,
        S_LATCH_1 = 2'd2,
        S_CLEAR   = 2'd3
    } state_t;

    state_t state_q, state_d;
    logic [3:0] cursor_q, cursor_d;
    logic [8:0] led_q, led_d;

    // Combinational next-state and datapath logic (full assignments -> no latches)
    always_comb begin
        state_d  = state_q;
        cursor_d = cursor_q;
        led_d    = led_q;

        case (state_q)
            S_IDLE: begin
                if (clear_pulse) begin
                    state_d = S_CLEAR;
                end else if (place1_pulse) begin
                    state_d = S_LATCH_1;
                end else if (move_pulse) begin
                    state_d = S_MOVE;
                end
            end

            S_MOVE: begin
                if (cursor_q >= 4'd8) begin
                    cursor_d = 4'd0;
                end else begin
                    cursor_d = cursor_q + 4'd1;
                end
                state_d = S_IDLE;
            end

            S_LATCH_1: begin
                led_d[cursor_q] = 1'b1;
                state_d         = S_IDLE;
            end

            S_CLEAR: begin
                led_d    = 9'b000000000;
                cursor_d = 4'd0;
                state_d  = S_IDLE;
            end

            default: begin
                state_d  = S_IDLE;
                cursor_d = 4'd0;
                led_d    = 9'b000000000;
            end
        endcase
    end

    // Sequential state and register updates
    always_ff @(posedge clk) begin
        if (!rst_n) begin
            state_q  <= S_IDLE;
            cursor_q <= 4'd0;
            led_q    <= 9'b000000000;
        end else begin
            state_q  <= state_d;
            cursor_q <= cursor_d;
            led_q    <= led_d;
        end
    end

    assign cursor_idx = cursor_q;
    assign led_state  = led_q;

endmodule
