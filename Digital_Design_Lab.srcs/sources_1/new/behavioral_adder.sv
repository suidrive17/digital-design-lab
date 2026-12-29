`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2026 11:51:04
// Design Name: 
// Module Name: behavioral_adder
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


module behavioral_adder(
    input [3:0] a,
    input [3:0] b,
    output [3:0] sum,
    output cout
    );

    // Calculate sum and carry
    assign {cout, sum} = a + b;

endmodule
