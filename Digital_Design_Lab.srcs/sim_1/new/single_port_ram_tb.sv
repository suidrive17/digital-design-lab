`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 10:31:31
// Design Name: 
// Module Name: single_port_ram_tb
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


module single_port_ram_tb();
    localparam int WIDTH = 8;
    localparam int ADDR_WIDTH = 8;

    // Input signals
    logic clk;
    logic we;
    logic [ADDR_WIDTH-1:0] addr;
    logic [WIDTH-1:0] write_data;

    // Output signals
    logic [WIDTH-1:0] read_data;

    // Instantiate DUT
    single_port_ram #(.WIDTH(WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) dut(
        .clk(clk),
        .we(we),
        .addr(addr),
        .write_data(write_data),
        .read_data(read_data)
    );

    // Clock generator
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Test procedures
    task check_data(
        input logic [WIDTH-1:0] expected_data
    );
        // Compare actual and expected data
        if (read_data !== expected_data) begin
            $error("Test failed: Addr = %0d, Data = %0d, Expected = %0d", addr, read_data, expected_data);
        end
        else begin
            $display("Test passed: Addr = %0d, Data = %0d", addr, read_data);
        end
    endtask

    // Test sequence
    initial begin 
        // Test 1: Write 50 to address 5
        we = 1'b1;
        addr = 8'd5;
        write_data = 8'd50;

        @(posedge clk);
        #1;
        check_data('x);

        // Test 2: Read address 5
        we = 1'b0;

        @(posedge clk);
        #1;
        check_data(8'd50);

        // Test 3: Overwrite address 5
        we = 1'b1;
        write_data = 8'd100;

        @(posedge clk);
        #1;
        check_data(8'd50);

        // Test 4: Read the new value
        we = 1'b0;

        @(posedge clk);
        #1;
        check_data(8'd100);

        // Test 5: Write 200 to address 10
        we = 1'b1;
        addr = 8'd10;
        write_data = 8'd200;

        @(posedge clk);
        #1;
        check_data('x);

        // Test 6: Read address 10
        we = 1'b0;

        @(posedge clk);
        #1;
        check_data(8'd200);

        // Test 7: Verify address 5 retains its value
        addr = 8'd5;

        @(posedge clk);
        #1;
        check_data(8'd100);

        $finish;
    end
endmodule
