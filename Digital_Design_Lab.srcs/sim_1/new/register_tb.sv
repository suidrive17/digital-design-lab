`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 17:40:44
// Design Name: 
// Module Name: register_tb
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


module register_tb();
    localparam int WIDTH = 8;

    // Input signals
    logic clk;
    logic rst;
    logic en;
    logic [WIDTH-1:0] d;

    // Output signals
    logic [WIDTH-1:0] q;

    // Instantiate DUT
    register #(.WIDTH(WIDTH)) dut(
        .clk(clk),
        .rst(rst),
        .en(en),
        .d(d),
        .q(q)
    );

    // Clock generator
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        // Reset
        rst = 1'b1;
        en = 1'b0;
        d = 8'b11111111;

        @(posedge clk);
        #1;
        check_q('0);

        // Capture data 
        rst = 1'b0;
        en = 1'b1;
        d = 8'b10101010;

        @(posedge clk);
        #1;
        check_q(8'b10101010);

        // Retain data
        en = 1'b0;
        d = 8'b11110000;

        @(posedge clk);
        #1;
        check_q(8'b10101010);

        // Capture data again
        en = 1'b1;
        
        @(posedge clk);
        #1;
        check_q(8'b11110000);

        // Reset priority
        rst = 1'b1;
        d = '1;

        @(posedge clk);
        #1;
        check_q('0);

        $finish;
    end

    task check_q(
        input logic [WIDTH-1:0] expected_q
    );
        if (q !== expected_q) begin
            $error("Test failed: Q = %b, expected = %b", q, expected_q);
        end
        else begin
            $display("Test passed: Q = %b", q);
        end
    endtask

endmodule
