module alu #(
    parameter int WIDTH = 8
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic [2:0]       operation,
    output logic [WIDTH-1:0] result,
    output logic             zero,
    output logic             carry,
    output logic             overflow
);
    localparam logic [2:0] ALU_ADD  = 3'b000;
    localparam logic [2:0] ALU_SUB  = 3'b001;
    localparam logic [2:0] ALU_AND  = 3'b010;
    localparam logic [2:0] ALU_OR   = 3'b011;
    localparam logic [2:0] ALU_XOR  = 3'b100;
    localparam logic [2:0] ALU_SLL  = 3'b101;
    localparam logic [2:0] ALU_SRL  = 3'b110;

    logic [WIDTH:0] arithmetic_result;

    always_comb begin
        result = '0;
        carry = 1'b0;
        overflow = 1'b0;
        arithmetic_result = '0;

        case (operation)
            ALU_ADD: begin
                arithmetic_result = {1'b0, a} + {1'b0, b};
                result = arithmetic_result[WIDTH-1:0];
                carry = arithmetic_result[WIDTH];
                overflow = ~(a[WIDTH-1] ^ b[WIDTH-1]) &
                           (result[WIDTH-1] ^ a[WIDTH-1]);
            end
            ALU_SUB: begin
                arithmetic_result = {1'b0, a} - {1'b0, b};
                result = arithmetic_result[WIDTH-1:0];
                carry = ~arithmetic_result[WIDTH];
                overflow = (a[WIDTH-1] ^ b[WIDTH-1]) &
                           (result[WIDTH-1] ^ a[WIDTH-1]);
            end
            ALU_AND: result = a & b;
            ALU_OR:  result = a | b;
            ALU_XOR: result = a ^ b;
            ALU_SLL: result = a << b;
            ALU_SRL: result = a >> b;
            default: result = '0;
        endcase

        zero = (result == '0);
    end
endmodule
