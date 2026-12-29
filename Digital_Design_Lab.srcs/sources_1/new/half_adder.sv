module half_adder(
    input logic a,
    input logic b,
    output logic sum,
    output logic carry
);
    // Calculate sum
    assign sum = a ^ b;

    // Calculate carry
    assign carry = a & b;

endmodule