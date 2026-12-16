`timescale 1ns/1ps

module tb_matrix3x3_latch_core;

    logic       clk;
    logic       rst_n;
    logic       move_pulse;
    logic       place1_pulse;
    logic       clear_pulse;
    logic [3:0] cursor_idx;
    logic [8:0] led_state;

    // Golden reference model registers
    logic [3:0]  exp_cursor;
    logic [8:0]  exp_led;
    logic [14:0] py_vectors [0:16]; // 17 vectors from golden_model.py
    logic [1:0]  py_op;
    logic [3:0]  py_cursor;
    logic [8:0]  py_led;

    // Error & coverage tracking
    int error_count;
    int seen_s_idle;
    int seen_s_move;
    int seen_s_latch1;
    int seen_s_clear;

    // Instantiate DUT (Design Under Test)
    matrix3x3_latch_core dut (
        .clk         (clk),
        .rst_n       (rst_n),
        .move_pulse  (move_pulse),
        .place1_pulse(place1_pulse),
        .clear_pulse (clear_pulse),
        .cursor_idx  (cursor_idx),
        .led_state   (led_state)
    );

    // 100 MHz clock (10 ns period)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // VCD waveform dump for GTKWave / QuestaSim inspection
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_matrix3x3_latch_core);
    end

    // Task to drive a clean 1-cycle 'move' pulse and update golden model
    task automatic do_move();
        @(negedge clk);
        move_pulse = 1'b1;
        @(posedge clk);
        exp_cursor = (exp_cursor >= 4'd8) ? 4'd0 : (exp_cursor + 4'd1);
        @(negedge clk);
        move_pulse = 1'b0;
        check_outputs("after move_pulse");
    endtask

    // Task to drive a clean 1-cycle 'place_1' pulse and update golden model
    task automatic do_place_1();
        @(negedge clk);
        place1_pulse = 1'b1;
        @(posedge clk);
        exp_led[exp_cursor] = 1'b1;
        @(negedge clk);
        place1_pulse = 1'b0;
        check_outputs("after place1_pulse");
    endtask

    // Task to drive a clean 1-cycle 'clear' pulse and update golden model
    task automatic do_clear();
        @(negedge clk);
        clear_pulse = 1'b1;
        @(posedge clk);
        exp_led    = 9'b000000000;
        exp_cursor = 4'd0;
        @(negedge clk);
        clear_pulse = 1'b0;
        check_outputs("after clear_pulse");
    endtask

    task automatic check_outputs(input string tag);
        @(posedge clk);   // DUT outputs result 1 clock after sampling edge
        #1;               // Small delay after NBA finishes
        if (cursor_idx !== exp_cursor || led_state !== exp_led) begin
            error_count++;
            $display("[FAIL] t=%0t (%s): cursor=%0d (exp %0d), led=%b (exp %b)",
                     $time, tag, cursor_idx, exp_cursor, led_state, exp_led);
        end
    endtask

    // Monitor FSM internal states for coverage reporting
    always @(posedge clk) begin
        if (!rst_n) begin
            seen_s_idle <= 1;
        end else begin
            case (dut.state_q)
                2'd0: seen_s_idle   <= 1;
                2'd1: seen_s_move   <= 1;
                2'd2: seen_s_latch1 <= 1;
                2'd3: seen_s_clear  <= 1;
                default: ;
            endcase
        end
    end

    // Directed + Python golden vector + randomized test sequence
    initial begin
        rst_n         = 1'b0;
        move_pulse    = 1'b0;
        place1_pulse  = 1'b0;
        clear_pulse   = 1'b0;
        exp_cursor    = 4'd0;
        exp_led       = 9'b000000000;
        error_count   = 0;
        seen_s_idle   = 0;
        seen_s_move   = 0;
        seen_s_latch1 = 0;
        seen_s_clear  = 0;

        // 1. Hold reset and release
        repeat (3) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        check_outputs("after reset release");

        // 2. Latch LED 0, move to LED 4, latch LED 4, wrap around to LED 8, latch LED 8
        do_place_1();           // idx 0 -> 1
        repeat (4) do_move();   // idx 0 -> 4
        do_place_1();           // idx 4 -> 1
        repeat (4) do_move();   // idx 4 -> 8
        do_place_1();           // idx 8 -> 1

        // 3. Wrap cursor from 8 back to 0 and re-latching an already-1 bit should stay 1
        do_move();              // idx 8 -> 0 (wrap check)
        do_place_1();           // idx 0 is already 1, stays 1

        // 4. Clear all LEDs and return cursor to 0
        do_clear();

        // 4b. Verify against Python golden_model.py vectors (17 vectors)
        $readmemb("golden_vectors.mem", py_vectors);
        for (int i = 0; i < 17; i++) begin
            {py_op, py_cursor, py_led} = py_vectors[i];
//loop
            case (py_op)
                2'b00: do_move();
                2'b01: do_place_1();
                2'b10: do_clear();
                2'b11: begin
                    @(negedge clk);
                    rst_n = 1'b0;
                    repeat (2) @(posedge clk);
                    @(negedge clk);
                    rst_n = 1'b1;
                    exp_cursor = 4'd0;
                    exp_led    = 9'b0;
                    check_outputs("python vector reset");
                end
            endcase

            if (cursor_idx !== py_cursor || led_state !== py_led) begin
                error_count++; //membandingkan keluaran nyata dan kunci jawaban
                $display("[FAIL] Python vector %0d: got cursor=%0d led=%b, exp cursor=%0d led=%b",
                         i, cursor_idx, led_state, py_cursor, py_led);
            end //jika cocok tidak ada error jika beda error count +1
        end

        // 5. Randomized stress test
        for (int i = 0; i < 40; i++) begin
            int op;
            op = $urandom_range(0, 9);
            if (op < 5) begin
                do_move();
            end else if (op < 9) begin
                do_place_1();
            end else begin
                do_clear();
            end
        end

        // Final summary
        $display("--------------------------------------------------");
        $display("FSM State Coverage: IDLE=%0d MOVE=%0d LATCH_1=%0d CLEAR=%0d",
                 seen_s_idle, seen_s_move, seen_s_latch1, seen_s_clear);
        if (error_count == 0 && seen_s_idle && seen_s_move && seen_s_latch1 && seen_s_clear) begin
            $display("TESTBENCH RESULT: PASS (0 errors, all 4 FSM states visited)");
        end else begin
            $display("TESTBENCH RESULT: FAIL (errors=%0d)", error_count);
        end
        $display("--------------------------------------------------");

        $finish;
    end

endmodule