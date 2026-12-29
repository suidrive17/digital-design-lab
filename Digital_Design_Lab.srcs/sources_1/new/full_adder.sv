`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 16:30:13
// Design Name: 
// Module Name: full_adder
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


module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
    );

    // Internal signals
    logic s1;
    logic c1;
    logic c2;

    // First half adder
    half_adder ha1(
        .a(a),  // Port half_adder(signal full_adder)
        .b(b),
        .sum(s1),
        .carry(c1)
    );

    // Second half adder
    half_adder ha2(
        .a(s1),
        .b(cin),
        .sum(sum),
        .carry(c2)
    );

    // Calculate carry out
    assign cout = c1 | c2;

endmodule
