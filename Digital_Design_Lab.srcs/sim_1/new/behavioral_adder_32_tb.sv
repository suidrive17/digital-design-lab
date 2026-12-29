`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 20:18:27
// Design Name: 
// Module Name: behavioral_adder_32_tb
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


module behavioral_adder_32_tb();
    // Input signals
    logic [31:0] a;
    logic [31:0] b;

    // Output signals
    logic [31:0] sum;
    logic cout;

    // Expected result
    logic [32:0] expected_result; 

    // Test counters
    int passed_tests = 0;
    int failed_tests = 0;

    // Instantiate behavioral adder 32
    // Connect testbench signals
    behavioral_adder_32 dut(
        .a(a),
        .b(b),
        .sum(sum),
        .cout(cout)
    );

    // Test procedure
    task run_test(
        input logic [31:0] test_a,
        input logic [31:0] test_b
    );

        a = test_a;
        b = test_b;

        expected_result = a + b;

        #10;
        
        // Check output signals
        if (sum !== expected_result[31:0] || cout !== expected_result[32]) begin
            failed_tests++;
            $error("Test failed: A = %h, B = %h", a, b);
        end
        else begin
            passed_tests++;
        end
    endtask

    // Execute directed and random tests
    initial begin
        // Directed tests
        run_test(32'd0, 32'd0);
        run_test(32'd10, 32'd20);
        run_test(32'hFFFFFFFF, 32'd0);
        run_test(32'hFFFFFFFF, 32'd1);
        run_test(32'hFFFFFFFF, 32'hFFFFFFFF);

        // Random tests
        for (int i = 0; i < 1000; i++) begin
            run_test($urandom(), $urandom());
        end

        if (failed_tests == 0) begin
            $display("ALL TESTS PASSED");
        end
        else begin
            $display("TESTS FAILED");
        end

        $finish;
    end
endmodule
