`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 19:34:56
// Design Name: 
// Module Name: behavioral_adder_32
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


module behavioral_adder_32(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum,
    output cout
    );

    // Calculate sum and carry
    assign {cout, sum} = a + b;

endmodule
