`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 17:29:27
// Design Name: 
// Module Name: d_flip_flop_tb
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


module d_flip_flop_tb();
    // Input signals
    logic clk;
    logic d;
    logic rst;
    logic en;

    // Output signals
    logic q;

    // Instantiate DUT
    d_flip_flop dut(
        .clk(clk),
        .d(d),
        .rst(rst),
        .en(en),
        .q(q)
    );

    /* 
    initial - Executes once
    always - Repeats continuously
    always_comb - Executes when relevant inputs change, and once at startup
    always_ff @(posedge clk) - 	Executes on the rising clock edge
    */

    // Clock generator
    initial clk = 1'b0;     // At 0 ns we set clk to 0
    always #5 clk = ~clk;   // wait 5 ns and invert current clock value

    // Generate test stimulus
    initial begin
        d = 1'b1;
        rst = 1'b0;
        en = 1'b1;

        // Check data capture
        @(posedge clk);
        #1;
        check_q(1'b1);

        // Retain data when disabled
        en = 1'b0;
        d = 1'b0;

        @(posedge clk);
        #1;
        check_q(1'b1);

        // Capture data when enabled again
        en = 1'b1;

        @(posedge clk);
        #1;
        check_q(1'b0);

        // Store 1 before testing reset
        d = 1'b1;

        @(posedge clk);
        #1;
        check_q(1'b1);

        // Reset has priority over enable
        en = 1'b0;
        rst = 1'b1;

        #1;
        check_q(1'b1);

        @(posedge clk);
        #1;
        check_q(1'b0);

        $finish;
    end

    // Test procedure
    task check_q(
        input logic expected_q
    );
        if (q !== expected_q) begin
            $error("Test failed: Q = %b, expected = %b", q, expected_q);
        end
        else begin
            $display("Test passed: Q = %b", q);
        end
    endtask

    

endmodule
