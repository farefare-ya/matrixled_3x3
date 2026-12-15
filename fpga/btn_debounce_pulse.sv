`timescale 1ns/1ps

module btn_debounce_pulse #(
    parameter int DEBOUNCE_CYCLES = 4
) (
    input  logic clk,
    input  logic rst_n,
    input  logic noisy_in,
    output logic pulse_out
);

    // 2-FF synchronizer to reduce metastability on asynchronous button inputs
    logic sync_0, sync_1;
    logic clean_state, clean_state_q;
    int   cnt;

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            sync_0 <= 1'b0;
            sync_1 <= 1'b0;
        end else begin
            sync_0 <= noisy_in;
            sync_1 <= sync_0;
        end
    end

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            cnt           <= 0;
            clean_state   <= 1'b0;
            clean_state_q <= 1'b0;
            pulse_out     <= 1'b0;
        end else begin
            clean_state_q <= clean_state;

            if (sync_1 == clean_state) begin
                cnt <= 0;
            end else begin
                if (cnt >= DEBOUNCE_CYCLES - 1) begin
                    clean_state <= sync_1;
                    cnt         <= 0;
                end else begin
                    cnt <= cnt + 1;
                end
            end

            // Single-cycle pulse on rising edge of debounced button
            pulse_out <= (clean_state && !clean_state_q);
        end
    end

endmodule
