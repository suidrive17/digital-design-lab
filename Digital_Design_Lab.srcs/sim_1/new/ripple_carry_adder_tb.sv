`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 00:19:48
// Design Name: 
// Module Name: ripple_carry_adder_tb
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


module ripple_carry_adder_tb();
    // Input signals
    logic [3:0] a;
    logic [3:0] b;

    // Output signals
    logic [3:0] sum;
    logic cout;

    // Expected result
    logic [4:0] expected_result;

    // Instantiate ripple carry adder
    // Connect testbench signals 
    ripple_carry_adder dut(
        .a(a),
        .b(b),
        .sum(sum),
        .cout(cout)
    );

    // Test procedure
    task run_test(
        input logic [3:0] test_a,
        input logic [3:0] test_b
    );
        // Set input signals
        a = test_a;
        b = test_b;

        // Calculate expected result
        expected_result = a + b;

        // Wait for output signals to settle
        #10;

        // Check output signals
        if (sum !== expected_result[3:0] || cout !== expected_result[4]) begin
            $error("Test failed: A = %b, B = %b", a, b);
        end
        else begin
            $display("Test passed: A = %b, B = %b, Sum = %b, Cout = %b", a, b, sum, cout);
        end
    endtask

    // Execute all possible input combinations
    initial begin
        for (int i = 0; i < 16; i++) begin
            for (int j = 0; j < 16; j++) begin
                run_test(i, j);
            end
        end
        
        $finish;
    end

endmodule
