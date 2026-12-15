`timescale 1ns/1ps
module tb_matrix3x3_fpga_top;
    logic clk = 0, rst_n = 0;
    logic move_btn_raw = 0, place1_btn_raw = 0, clear_btn_raw = 0;
    logic [3:0] cursor_idx;
    logic [8:0] led_state;
    logic [3:0] exp_cursor = 0;
    logic [8:0] exp_led = 0;
    int errors = 0;

    matrix3x3_fpga_top #(.DEBOUNCE_CYCLES(4)) dut (
        .clk(clk), .rst_n(rst_n),
        .move_btn_raw(move_btn_raw), .place1_btn_raw(place1_btn_raw),
        .clear_btn_raw(clear_btn_raw),
        .cursor_idx(cursor_idx), .led_state(led_state));

    always #5 clk = ~clk;

    initial begin $dumpfile("dump_top.vcd"); $dumpvars(0, tb_matrix3x3_fpga_top); end

    task automatic set_btn(input int which, input logic v);
        case (which)
            0: move_btn_raw   = v;
            1: place1_btn_raw = v;
            default: clear_btn_raw = v;
        endcase
    endtask

    // tekan dengan bouncing: 3 glitch pendek, lalu stabil, lalu lepas
    task automatic press(input int which);
        repeat (3) begin
            set_btn(which, 1); repeat (2) @(posedge clk);
            set_btn(which, 0); repeat (1) @(posedge clk);
        end
        set_btn(which, 1); repeat (12) @(posedge clk);
        set_btn(which, 0); repeat (12) @(posedge clk);
    endtask

    task automatic check(input string tag);
        if (cursor_idx !== exp_cursor || led_state !== exp_led) begin
            errors++;
            $display("[FAIL] %s: cursor=%0d (exp %0d) led=%b (exp %b)",
                     tag, cursor_idx, exp_cursor, led_state, exp_led);
        end
    endtask

    initial begin
        repeat (5) @(posedge clk);
        rst_n = 1;
        repeat (3) @(posedge clk);
        check("after reset");

        press(1); exp_led[exp_cursor] = 1'b1;   check("place1");
        press(0); exp_cursor = exp_cursor + 1;  check("move 1");
        press(0); exp_cursor = exp_cursor + 1;  check("move 2");
        press(1); exp_led[exp_cursor] = 1'b1;   check("place1 at 2");

        // glitch pendek tanpa tekanan stabil: tidak boleh ada efek
        move_btn_raw = 1; repeat (2) @(posedge clk);
        move_btn_raw = 0; repeat (12) @(posedge clk);
        check("glitch ignored");

        press(2); exp_led = '0; exp_cursor = 0; check("clear");

        $display("----------------------------------------");
        if (errors == 0) $display("WRAPPER TB RESULT: PASS");
        else             $display("WRAPPER TB RESULT: FAIL (errors=%0d)", errors);
        $display("----------------------------------------");
        $finish;
    end
endmodule

