`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 15:21:38
// Design Name: 
// Module Name: alu_tb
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


module alu_tb();
    localparam int WIDTH = 8;                           // Signal width
    localparam int NUM_VALUES = 2 ** WIDTH;             // Loop range
    localparam int MAX_UNSIGNED = NUM_VALUES - 1;       // Carry checking
    localparam int MAX_SIGNED = NUM_VALUES / 2 - 1;     // Overflow checking
    localparam int MIN_SIGNED = -NUM_VALUES / 2;        // Overflow checking

    // ALU input signals
    logic [WIDTH-1:0] a;  // testbench signal
    logic [WIDTH-1:0] b;
    logic [2:0] op;

    // Actual ALU output signals
    logic [WIDTH-1:0] result;
    logic carry;
    logic zero;

    // Expected output values 
    logic [WIDTH-1:0] expected_result;
    logic expected_zero;
    logic expected_carry;

    // Test counters
    int passed_tests = 0;
    int failed_tests = 0;

    // Actual ALU output signals
    logic negative;
    logic overflow;

    // Expected output values
    logic expected_negative;
    logic expected_overflow;

    // Signed reference values
    int signed_a;
    int signed_b;
    int signed_result;

    alu #(.WIDTH(WIDTH)) dut(
        .a(a),  // ALU module PORT(testbench signal)
        .b(b),
        .op(op),
        .result(result),
        .carry(carry),
        .zero(zero),
        .negative(negative),
        .overflow(overflow)
    );
    
    task run_test(
        input logic [WIDTH-1:0] test_a,
        input logic [WIDTH-1:0] test_b,
        input logic [WIDTH-1:0] expected_result,
        input logic expected_carry,
        input logic expected_zero,
        input logic expected_negative,
        input logic expected_overflow
    );
    
        // Set input signals
        a = test_a;
        b = test_b;
        
        // Wait for output signals to settle
        #10;
        
        // Check output signals
        if ((result !== expected_result) || (carry !== expected_carry) || (zero !== expected_zero) ||
            (negative !== expected_negative) || (overflow !== expected_overflow)) begin  
            failed_tests++;
            $error("Test failed: OP = %b, A = %b, B = %b", op, a, b);
        end
        else begin
            passed_tests++;
        end
    endtask
        
        initial begin
            // Test all opcodes
            for (int k = 0; k < 8; k++) begin
                op = k[2:0];

                // Test all input combinations
                for (int i = 0; i < NUM_VALUES; i++) begin          // value A
                    for (int j = 0; j < NUM_VALUES; j++) begin      // value B
                        // Interpret input values as signed numbers
                        signed_a = $signed(i[WIDTH-1:0]);
                        signed_b = $signed(j[WIDTH-1:0]);

                        // Default expected flag values
                        expected_carry = 1'b0;
                        expected_overflow = 1'b0;

                        // Calculate expected result
                        case (op)
                            3'b000: begin
                                expected_result = i[WIDTH-1:0] + j[WIDTH-1:0];
                                expected_carry = (i + j > MAX_UNSIGNED);
                                signed_result = signed_a + signed_b;
                                expected_overflow = (signed_result > MAX_SIGNED  || signed_result < MIN_SIGNED);
                            end

                            3'b001: begin
                                expected_result = i[WIDTH-1:0] - j[WIDTH-1:0];
                                expected_carry = (i < j);
                                signed_result = signed_a - signed_b;
                                expected_overflow = (signed_result > MAX_SIGNED || signed_result < MIN_SIGNED);
                            end

                            3'b010: expected_result = i[WIDTH-1:0] & j[WIDTH-1:0];  // AND op
                            3'b011: expected_result = i[WIDTH-1:0] | j[WIDTH-1:0];  // OR op
                            3'b100: expected_result = i[WIDTH-1:0] ^ j[WIDTH-1:0];  // XOR op
                            3'b101: expected_result = ~i[WIDTH-1:0];          // NOT op

                            default: expected_result = '0;
                        endcase

                        // Calculate expected flags
                        expected_zero = (expected_result == '0);
                        expected_negative = expected_result[WIDTH-1];

                        // Execute test
                        run_test(i[WIDTH-1:0], j[WIDTH-1:0], expected_result, expected_carry, expected_zero,
                                 expected_negative, expected_overflow);
                    end
                end
            end

            // Display test summary
            $display("--------------------------------");
            $display("Total tests: %0d", passed_tests + failed_tests);
            $display("Passed tests: %0d", passed_tests);
            $display("Failed tests: %0d", failed_tests);

            if (failed_tests == 0) begin
                $display("ALL TESTS PASSED");
            end
            else begin
                $display("TESTS FAILED");
            end

            // End simulation
            $finish;
        end 
endmodule
