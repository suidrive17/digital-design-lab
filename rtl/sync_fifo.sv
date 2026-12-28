module sync_fifo #(
    parameter int DATA_WIDTH = 8,
    parameter int DEPTH = 8,
    parameter int PTR_WIDTH = (DEPTH > 1) ? $clog2(DEPTH) : 1,
    parameter int COUNT_WIDTH = $clog2(DEPTH + 1)
) (
    input  logic                  clk,
    input  logic                  reset,
    input  logic                  write_enable,
    input  logic                  read_enable,
    input  logic [DATA_WIDTH-1:0] data_in,
    output logic [DATA_WIDTH-1:0] data_out,
    output logic                  full,
    output logic                  empty,
    output logic [COUNT_WIDTH-1:0] count
);
    logic [DATA_WIDTH-1:0] memory [0:DEPTH-1];
    logic [PTR_WIDTH-1:0] read_pointer, write_pointer;
    logic write_accepted, read_accepted;

    assign full = (count == DEPTH);
    assign empty = (count == 0);
    assign write_accepted = write_enable && !full;
    assign read_accepted = read_enable && !empty;

    always_ff @(posedge clk) begin
        if (reset) begin
            read_pointer <= '0;
            write_pointer <= '0;
            count <= '0;
            data_out <= '0;
        end else begin
            if (write_accepted) begin
                memory[write_pointer] <= data_in;
                if (write_pointer == DEPTH - 1)
                    write_pointer <= '0;
                else
                    write_pointer <= write_pointer + 1'b1;
            end

            if (read_accepted) begin
                data_out <= memory[read_pointer];
                if (read_pointer == DEPTH - 1)
                    read_pointer <= '0;
                else
                    read_pointer <= read_pointer + 1'b1;
            end

            case ({write_accepted, read_accepted})
                2'b10: count <= count + 1'b1;
                2'b01: count <= count - 1'b1;
                default: count <= count;
            endcase
        end
    end
endmodule
