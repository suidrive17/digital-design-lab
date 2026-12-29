`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 17:13:42
// Design Name: 
// Module Name: d_flip_flop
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


module d_flip_flop(
    input logic clk,
    input logic d,
    input logic rst,
    input logic en,
    output logic q
);

    // Capture data on rising edge 
    always_ff @(posedge clk) begin 
        if (rst) begin  // active high reset
            q <= 1'b0;
        end
        else if (en) begin
            q <= d;     // capture D
        end
    end

endmodule
