module enabled_register #(
    parameter int WIDTH = 8
) (
    input  logic             clk,
    input  logic             reset,
    input  logic             enable,
    input  logic [WIDTH-1:0] data_in,
    output logic [WIDTH-1:0] data_out
);
    always_ff @(posedge clk) begin
        if (reset)
            data_out <= '0;
        else if (enable)
            data_out <= data_in;
    end
endmodule
