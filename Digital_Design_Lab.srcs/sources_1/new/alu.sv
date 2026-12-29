`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 13:59:05
// Design Name: 
// Module Name: alu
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

module alu #(
    parameter int WIDTH = 4
)(
    input logic [WIDTH-1:0] a,
    input logic [WIDTH-1:0] b,
    input logic [2:0] op,
    output logic [WIDTH-1:0] result,
    output logic carry,
    output logic zero,
    output logic negative,
    output logic overflow
    );
    
    always_comb begin
        // Default flag value 
        carry = 1'b0;
        overflow = 1'b0;
        case (op)
            3'b000: begin
                {carry, result} = a + b;
                overflow = (a[WIDTH-1] == b[WIDTH-1]) && (result[WIDTH-1] != a[WIDTH-1]);
            end
            3'b001: begin
                {carry, result} = a - b;
                overflow = (a[WIDTH-1] != b[WIDTH-1]) && (result[WIDTH-1] != a[WIDTH-1]);
            end
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            3'b101: result = ~a;

            default: result = '0;
        endcase
    end

    assign zero = (result == '0);
    assign negative = result[WIDTH-1];
    
endmodule
