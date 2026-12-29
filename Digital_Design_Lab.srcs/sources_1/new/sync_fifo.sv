`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 20:18:22
// Design Name: 
// Module Name: sync_fifo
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

module sync_fifo #(
    parameter int WIDTH = 8,
    parameter int ADDR_WIDTH = 3
)(
    input logic clk,
    input logic rst,
    input logic wr_en,
    input logic rd_en,
    input logic [WIDTH-1:0] write_data,
    output logic [WIDTH-1:0] read_data,
    output logic full,
    output logic empty
);

    localparam int DEPTH = 2 ** ADDR_WIDTH;

    // Internal memory array 
    logic [WIDTH-1:0] mem [0:DEPTH-1];

    // Address pointers
    logic [ADDR_WIDTH-1:0] wr_ptr;
    logic [ADDR_WIDTH-1:0] rd_ptr;

    // Occupy counter
    logic [ADDR_WIDTH:0] count;

    // FIFO status flags
    assign empty = (count == 0);
    assign full = (count == DEPTH);

    // Valid operation signals
    logic wr_valid;
    logic rd_valid;

    assign wr_valid = wr_en && !full;
    assign rd_valid = rd_en && !empty;

    always_ff @(posedge clk) begin
        if (rst) begin
            wr_ptr <= '0;
            rd_ptr <= '0;
            count <= '0;
            read_data <= '0;
        end
        else begin
            if (wr_valid) begin
                mem[wr_ptr] <= write_data;
                wr_ptr <= wr_ptr + 1'b1;
            end
            
            if (rd_valid) begin
                read_data <= mem[rd_ptr];
                rd_ptr <= rd_ptr + 1'b1;
            end

            case ({wr_valid, rd_valid})
                2'b10: count <= count +1'b1;
                2'b01: count <= count - 1'b1;
                default: count <= count;
            endcase
        end
    end



endmodule
