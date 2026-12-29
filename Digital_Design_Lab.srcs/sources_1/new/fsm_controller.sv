`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.12.2026 21:55:32
// Design Name: 
// Module Name: fsm_controller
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


module fsm_controller(
    input logic clk,
    input logic rst,
    input logic start,
    input logic finished,
    output logic busy,
    output logic done
    );

    // State encoding
    typedef enum logic [1:0] {
        IDLE = 2'b00,
        RUN = 2'b01,
        DONE = 2'b10
    } state_t;

    // State signals
    state_t current_state;
    state_t next_state;

    // State register
    always_ff @(posedge clk) begin
        if (rst) begin
            current_state <= IDLE;
        end
        else begin
            current_state <= next_state;
        end
    end

    // Next state logic
    always_comb begin
        next_state = current_state;

        case (current_state)
            IDLE: begin
                if (start)
                    next_state = RUN;
            end

            RUN: begin
                if (finished)
                    next_state = DONE;
            end

            DONE: begin
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end

    // Combinational output logic
    assign busy = (current_state == RUN);
    assign done = (current_state == DONE);

endmodule
