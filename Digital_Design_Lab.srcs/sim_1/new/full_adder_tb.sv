`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 17:39:02
// Design Name: 
// Module Name: full_adder_tb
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


module full_adder_tb();
    // Input signals
    logic a;
    logic b;
    logic cin;

    // Output signals
    logic sum;
    logic cout;

    // Instantiate full adder
    // Connect testbench signals with full adder ports
    full_adder dut(
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    // Test procedure
    task run_test(
        input logic test_a,
        input logic test_b,
        input logic test_cin,
        input logic expected_sum,
        input logic expected_cout
    );

        // Set input signals
        a = test_a;
        b = test_b;
        cin = test_cin;

        #10;    // Wait 10ns for output signals to settle

        // Check output signals
        if ((sum !== expected_sum) || (cout !== expected_cout)) begin
            $error("Test failed: A=%b, B=%b, Cin=%b, Sum=%b (expected %b), Cout=%b (expected %b)",
                   a, b, cin, sum, expected_sum, cout, expected_cout);
        end
        else begin
            $display("Test passed: A=%b, B=%b, Cin=%b, Sum=%b, Cout=%b",
                     a, b, cin, sum, cout);
        end
    endtask

    // Carrying out tests
    initial begin
        // Test 1
        run_test(1'b0, 1'b0, 1'b0, 1'b0, 1'b0);

        // Test 2
        run_test(1'b0, 1'b0, 1'b1, 1'b1, 1'b0);

        // Test 3
        run_test(1'b0, 1'b1, 1'b0, 1'b1, 1'b0);

        // Test 4
        run_test(1'b0, 1'b1, 1'b1, 1'b0, 1'b1);
 
        // Test 5
        run_test(1'b1, 1'b0, 1'b0, 1'b1, 1'b0);

        // Test 6
        run_test(1'b1, 1'b0, 1'b1, 1'b0, 1'b1);

        // Test 7
        run_test(1'b1, 1'b1, 1'b0, 1'b0, 1'b1);

        // Test 8
        run_test(1'b1, 1'b1, 1'b1, 1'b1, 1'b1);

        $finish;
    end
endmodule
