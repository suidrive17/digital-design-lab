`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 00:42:32
// Design Name: 
// Module Name: single_port_ram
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

module single_port_ram #(
    parameter int WIDTH = 8,
    parameter int ADDR_WIDTH = 8
)(
    input logic clk,
    input logic we,
    input logic [ADDR_WIDTH-1:0] addr,
    input logic [WIDTH-1:0] write_data,
    output logic [WIDTH-1:0] read_data
);

    localparam int DEPTH = 2 ** ADDR_WIDTH;

    // Internal memory array
    logic [WIDTH-1:0] mem [0:DEPTH-1];

    // Synchronous read and write logic
    always_ff @(posedge clk) begin
        if (we) begin
            mem[addr] <= write_data;
        end
        
        read_data <= mem[addr];
    end


endmodule
