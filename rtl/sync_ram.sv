module sync_ram #(
    parameter int DATA_WIDTH = 8,
    parameter int ADDR_WIDTH = 4
) (
    input  logic                  clk,
    input  logic                  reset,
    input  logic                  write_enable,
    input  logic                  read_enable,
    input  logic [ADDR_WIDTH-1:0] write_address,
    input  logic [ADDR_WIDTH-1:0] read_address,
    input  logic [DATA_WIDTH-1:0] data_in,
    output logic [DATA_WIDTH-1:0] data_out
);
    localparam int DEPTH = 1 << ADDR_WIDTH;
    logic [DATA_WIDTH-1:0] memory [0:DEPTH-1];

    always_ff @(posedge clk) begin
        if (reset) begin
            data_out <= '0;
        end else begin
            if (write_enable)
                memory[write_address] <= data_in;

            if (read_enable) begin
                if (write_enable && (write_address == read_address))
                    data_out <= data_in;
                else
                    data_out <= memory[read_address];
            end
        end
    end
endmodule
