`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 23:26:15
// Design Name: 
// Module Name: fsm_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fsm_controller_tb();
    // Input signals
    logic clk;
    logic rst;
    logic start;
    logic finished;

    // Output signals
    logic busy;
    logic done;

    // Instantiate DUT
    fsm_controller dut(
        .clk(clk),
        .rst(rst),
        .start(start),
        .finished(finished),
        .busy(busy),
        .done(done)
    );

    // Clock generator
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Test procedure
    task check_outputs(
        input logic expected_busy,
        input logic expected_done
    );
        if (busy !== expected_busy || done !== expected_done) begin
            $error("Test failed: Busy = %b, Done = %b, Expected = %b %b", busy, done, expected_busy, expected_done);
        end
        else begin
            $display("Test passed: Busy = %b, Done = %b", busy, done);
        end
    endtask

    // Test sequence
    initial begin
        // Initialize inputs
        rst = 1'b1;
        start = 1'b0;
        finished = 1'b0;

        // Test 1: Reset to IDLE
        @(posedge clk);
        #1;
        check_outputs(1'b0, 1'b0);

        // Test 2: Remain in IDLE
        rst = 1'b0;

        @(posedge clk);
        #1;
        check_outputs(1'b0, 1'b0);

        // Test 3: Transition to RUN
        start = 1'b1;

        @(posedge clk);
        #1;
        check_outputs(1'b1, 1'b0);

        // Test 4: Remain in RUN
        start = 1'b0;

        @(posedge clk);
        #1;
        check_outputs(1'b1, 1'b0);

        // Test 5: Transition to DONE
        finished = 1'b1;

        @(posedge clk);
        #1;
        check_outputs(1'b0, 1'b1);

        // Test 6: Return to IDLE
        finished = 1'b0;

        @(posedge clk);
        #1;
        check_outputs(1'b0, 1'b0);

        // Test 7: Reset while running
        start = 1'b1;

        @(posedge clk);
        #1;
        check_outputs(1'b1, 1'b0);

        rst = 1'b1;

        @(posedge clk);
        #1;
        check_outputs(1'b0, 1'b0);

        $finish;
    end
endmodule
