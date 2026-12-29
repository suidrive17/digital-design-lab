`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 19:48:39
// Design Name: 
// Module Name: counter_tb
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


module counter_tb();
    localparam int WIDTH = 8;

    // Input signals
    logic clk;
    logic rst;
    logic en;

    // Output signals
    logic [WIDTH-1:0] count;

    // Instantiate DUT  
    counter #(.WIDTH(WIDTH)) dut(
        .clk(clk),
        .rst(rst),
        .en(en),
        .count(count)
    );

    // Clock generator
    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        // Reset
        rst = 1'b1;
        en = 1'b0;

        @(posedge clk);
        #1;
        check_count(0);

        // Increment counter
        rst = 1'b0;
        en = 1'b1;

        // executes following statement or block 5 times (5 rising clock edges)
        repeat (5) begin
            @(posedge clk);
            #1;
        end
        
        check_count(5);

        // Hold counter
        en = 1'b0;

        repeat (3) begin
            @(posedge clk);
            #1;
            check_count(5);
        end

        // Resume counting
        en = 1'b1;

        @(posedge clk);
        #1;
        check_count(6);

        // Reset priority
        rst = 1'b1;

        @(posedge clk);
        #1;
        check_count(0);

        // Test counter overflow
        rst = 1'b0;
        en = 1'b1;

        repeat (255) begin
            @(posedge clk);
            #1;
        end

        check_count(255);

        @(posedge clk);
        #1;
        check_count(0);

        @(posedge clk);
        #1;
        check_count(1);

        $finish;
    end


    task check_count(
        input logic [WIDTH-1:0] expected_count
    );
        if (count !== expected_count) begin
            $error("Test failed: Count = %0d, expected = %0d", count, expected_count);
        end
        else begin
            $display("Test passed: Count = %0d", count);
        end
    endtask



endmodule
