`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2026 01:09:06
// Design Name: 
// Module Name: register_file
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

module register_file #(
    parameter int WIDTH = 8,
    parameter int ADDR_WIDTH = 3
)(
    input logic clk,
    input logic rst,
    input logic we,
    input logic [ADDR_WIDTH-1:0] write_addr,
    input logic [WIDTH-1:0] write_data,
    input logic [ADDR_WIDTH-1:0] read_addr_a,
    input logic [ADDR_WIDTH-1:0] read_addr_b,
    output logic [WIDTH-1:0] read_data_a,
    output logic [WIDTH-1:0] read_data_b
);

    localparam int DEPTH = 2 ** ADDR_WIDTH;

    // Internal register array
    logic [WIDTH-1:0] registers [0:DEPTH-1];

    // Synchronous reset and write logic
    always_ff @(posedge clk) begin
        if (rst) begin
            for (int i = 0; i < DEPTH; i++) begin
                registers[i] <= '0;
            end
        end
        else if (we) begin
            registers[write_addr] <= write_data;
        end
    end

    // Combinational read ports
    assign read_data_a = registers[read_addr_a];
    assign read_data_b = registers[read_addr_b];

endmodule
