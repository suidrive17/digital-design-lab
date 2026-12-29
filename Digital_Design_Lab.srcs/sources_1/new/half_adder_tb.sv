`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 12:10:41
// Design Name: 
// Module Name: half_adder_tb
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


module half_adder_tb();
    // Input signals
    logic a;
    logic b;

    // Output signals
    logic sum;
    logic carry;

    // Instantiate half adder
    // Connect testbench signals with half adder ports
    half_adder dut( 
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    // Validation mechanism
    task run_test(
        input logic test_a,
        input logic test_b,
        input logic expected_sum,
        input logic expected_carry
    );

        // Set input signals
        a = test_a;
        b = test_b;

        // Wait 10ns for output signals to settle
        #10;

        // Check output signals
        if ((sum !== expected_sum) || (carry !== expected_carry)) begin
            $error("Test failed: A = %b, B = %b", a, b);
        end
        else begin
            $display("Test passed: A = %b, B = %b", a, b);
        end

    endtask

    // Carrying out tests
    initial begin
        // Test 1
        run_test(1'b0, 1'b0, 1'b0, 1'b0);

        // Test 2
        run_test(1'b0, 1'b1, 1'b1, 1'b0);

        // Test 3
        run_test(1'b1, 1'b0, 1'b1, 1'b0);

        // Test 4
        run_test(1'b1, 1'b1, 1'b0, 1'b1);

        $finish;
    end
endmodule
