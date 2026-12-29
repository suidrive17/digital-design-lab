`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 01:07:35
// Design Name: 
// Module Name: sync_fifo_tb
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


module sync_fifo_tb();
    localparam int WIDTH = 8;
    localparam int ADDR_WIDTH = 3;
    localparam int DEPTH = 2 ** ADDR_WIDTH;

    // Input signals
    logic clk;
    logic rst;
    logic wr_en;
    logic rd_en;
    logic [WIDTH-1:0] write_data;

    // Output signals
    logic [WIDTH-1:0] read_data;
    logic full;
    logic empty;

    // Instantiate DUT
    sync_fifo #(.WIDTH(WIDTH), .ADDR_WIDTH(ADDR_WIDTH)) dut(
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .read_data(read_data),
        .write_data(write_data),
        .full(full),
        .empty(empty)
    );

    // Clock generator 
    initial clk = 1'b0;
    always #5 clk = ~clk;

    task write_fifo(
        input logic [WIDTH-1:0] data
    );
        wr_en = 1'b1;
        rd_en = 1'b0;
        write_data = data;

        @(posedge clk);
        #1;

        wr_en = 1'b0;
    endtask

    task read_fifo();
        wr_en = 1'b0;
        rd_en = 1'b1;

        @(posedge clk);
        #1;

        rd_en = 1'b0;
    endtask

    // Verify returned data
    task check_data(
        input logic [WIDTH-1:0] expected_data
    );
        if (read_data !== expected_data) begin
            $error("Test failed: Data = %0d, Expected = %0d", read_data, expected_data);
        end
        else begin
            $display("Test passed: Data = %0d", read_data);
        end
    endtask

    // Verify FIFO status flags
    task check_flags(
        input logic expected_full,
        input logic expected_empty
    );
        if ((full !== expected_full) || (empty !== expected_empty)) begin
            $error("Test failed: Full = %b, Empty = %b, Expected = %b %b",
                    full, empty, expected_full, expected_empty);
        end
        else begin
            $display("Test passed: Full = %b, Empty = %b", full, empty);
        end
    endtask

    // Test sequence
    initial begin
        // Initialize inputs
        rst = 1'b1;
        wr_en = 1'b0;
        rd_en = 1'b0;
        write_data = '0;

        // Test 1: Reset
        @(posedge clk);
        #1;
        check_flags(1'b0, 1'b1);
        check_data('0);

        rst = 1'b0;

        // Test 2: Write 3 elements
        write_fifo(8'd10);
        write_fifo(8'd20);
        write_fifo(8'd30);

        check_flags(1'b0, 1'b0);

        // Test 3: Verify FIFO ordering
        read_fifo();
        check_data(8'd10);

        read_fifo();
        check_data(8'd20);

        read_fifo();
        check_data(8'd30);

        check_flags(1'b0, 1'b1);

        // Test 4: Fill FIFO
        for (int i = 0; i < DEPTH; i++) begin
            write_fifo(WIDTH'(i + 1));
        end

        check_flags(1'b1, 1'b0);

        // Test 5: Overflow protection
        write_fifo(8'd99);
        check_flags(1'b1, 1'b0);

        // Test 6: Read all elements
        for (int i = 0; i < DEPTH; i++) begin
            read_fifo();
            check_data(WIDTH'(i + 1));
        end

        check_flags(1'b0, 1'b1);

        // Test 7: Underflow protection
        read_fifo();
        check_data(WIDTH'(DEPTH));
        check_flags(1'b0, 1'b1);

        // Test 8: Simultaneous read and write 
        write_fifo(8'd10);
        write_fifo(8'd20);

        wr_en = 1'b1;
        rd_en = 1'b1;
        write_data = 8'd30;

        @(posedge clk);
        #1;

        wr_en = 1'b0;
        rd_en = 1'b0;

        check_data(8'd10);
        check_flags(1'b0, 1'b0);

        read_fifo();
        check_data(8'd20);

        read_fifo();
        check_data(8'd30);

        check_flags(1'b0, 1'b1);

        // Test 9: Pointer wrap-around 
        for (int i = 0; i < 2 * DEPTH; i++) begin
            write_fifo(WIDTH'(i + 1));
            read_fifo();
            check_data(WIDTH'(i + 1));
            check_flags(1'b0, 1'b1);
        end

        // Test 10: Reset during operation
        write_fifo(8'd50);
        write_fifo(8'd100);

        rst = 1'b1;

        @(posedge clk);
        #1;

        check_flags(1'b0, 1'b1);
        check_data('0);

        rst = 1'b0;

        // Verify normal operation after reset
        write_fifo(8'd75);
        read_fifo();
        check_data(8'd75);
        check_flags(1'b0, 1'b1);

        $finish;
    end
endmodule
