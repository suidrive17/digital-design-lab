`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 14:41:24
// Design Name: 
// Module Name: register_file_tb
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


module register_file_tb();
    localparam int WIDTH = 8;
    localparam int ADDR_WIDTH = 3;

    // Input signals
    logic clk;
    logic rst;
    logic we;
    logic [ADDR_WIDTH-1:0] write_addr;
    logic [WIDTH-1:0] write_data;
    logic [ADDR_WIDTH-1:0] read_addr_a;
    logic [ADDR_WIDTH-1:0] read_addr_b;

    // Output signals
    logic [WIDTH-1:0] read_data_a;
    logic [WIDTH-1:0] read_data_b;

    // Instantiate dut
    register_file #(.WIDTH(WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) dut(
        .clk(clk),
        .rst(rst),
        .we(we),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_addr_a(read_addr_a),
        .read_addr_b(read_addr_b),
        .read_data_a(read_data_a),
        .read_data_b(read_data_b)
    );

    // Clock generator
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Test: Writing to register
    task write_reg(
        input logic [ADDR_WIDTH-1:0] addr,
        input logic [WIDTH-1:0] data
    );
        we = 1'b1;
        write_addr = addr;
        write_data = data;

        @(posedge clk);
        #1;

        we = 1'b0;
    endtask

    // Test: Reading from register
    task check_read(
        input logic [ADDR_WIDTH-1:0] addr_a,
        input logic [ADDR_WIDTH-1:0] addr_b,
        input logic [WIDTH-1:0] expected_a,
        input logic [WIDTH-1:0] expected_b
    );

        // Set read addresses
        read_addr_a = addr_a;
        read_addr_b = addr_b;

        // Wait for outputs to settle
        #1;

        // Compare actual and expected outputs
        if ((read_data_a !== expected_a) || (read_data_b !== expected_b)) begin
            $error("Test failed: A = %0d, expected = %0d, B = %0d, expected = %0d",
                   read_data_a, expected_a, read_data_b, expected_b);
        end
        else begin
            $display("Test passed: A = %0d, B = %0d", read_data_a, read_data_b);
        end
    endtask

    initial begin
        // Initialize input signals
        rst = 1'b1;
        we = 1'b0;
        write_addr = '0;
        write_data = '0;
        read_addr_a = '0;
        read_addr_b = '0;

        // Test 1: Reset all registers
        @(posedge clk);
        #1;
        rst = 1'b0;

        for (int i = 0; i < 2**ADDR_WIDTH; i++) begin
            check_read(i, i, '0, '0);
        end

        // Test 2: Write and read
        write_reg(3'd2, 8'd50);
        write_reg(3'd5, 8'd30);

        check_read(3'd2, 3'd5, 8'd50, 8'd30);

        // Test 3: Write disabled
        write_addr = 3'd2;
        write_data = 8'd99;

        @(posedge clk);
        #1;

        check_read(3'd2, 3'd5, 8'd50, 8'd30);

        // Test 4: Overwrite register
        write_reg(3'd2, 8'd100);
        check_read(3'd2, 3'd5, 8'd100, 8'd30);

        // Test 5: Reset priority
        rst = 1'b1;
        we = 1'b1;

        @(posedge clk);
        #1;

        check_read(3'd2, 3'd5, 8'd0, 8'd0);

        $finish;
    end

endmodule
