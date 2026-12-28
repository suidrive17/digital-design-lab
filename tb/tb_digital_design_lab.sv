module tb_digital_design_lab;
    localparam int WIDTH = 8;
    localparam int FIFO_DEPTH = 4;

    logic clk = 1'b0;
    logic reset = 1'b0;
    always #5 clk = ~clk;

    logic [WIDTH-1:0] alu_a, alu_b, alu_result;
    logic [2:0] alu_operation;
    logic alu_zero, alu_carry, alu_overflow;

    logic reg_enable;
    logic [WIDTH-1:0] reg_data_in, reg_data_out;

    logic serial_in, detected;

    logic ram_write_enable, ram_read_enable;
    logic [3:0] ram_write_address, ram_read_address;
    logic [WIDTH-1:0] ram_data_in, ram_data_out;

    logic fifo_write_enable, fifo_read_enable;
    logic [WIDTH-1:0] fifo_data_in, fifo_data_out;
    logic fifo_full, fifo_empty;
    logic [$clog2(FIFO_DEPTH+1)-1:0] fifo_count;

    alu #(.WIDTH(WIDTH)) dut_alu (
        .a(alu_a), .b(alu_b), .operation(alu_operation), .result(alu_result),
        .zero(alu_zero), .carry(alu_carry), .overflow(alu_overflow)
    );

    enabled_register #(.WIDTH(WIDTH)) dut_register (
        .clk(clk), .reset(reset), .enable(reg_enable),
        .data_in(reg_data_in), .data_out(reg_data_out)
    );

    sequence_detector_1011 dut_fsm (
        .clk(clk), .reset(reset), .serial_in(serial_in), .detected(detected)
    );

    sync_ram #(.DATA_WIDTH(WIDTH), .ADDR_WIDTH(4)) dut_ram (
        .clk(clk), .reset(reset), .write_enable(ram_write_enable),
        .read_enable(ram_read_enable), .write_address(ram_write_address),
        .read_address(ram_read_address), .data_in(ram_data_in),
        .data_out(ram_data_out)
    );

    sync_fifo #(.DATA_WIDTH(WIDTH), .DEPTH(FIFO_DEPTH)) dut_fifo (
        .clk(clk), .reset(reset), .write_enable(fifo_write_enable),
        .read_enable(fifo_read_enable), .data_in(fifo_data_in),
        .data_out(fifo_data_out), .full(fifo_full), .empty(fifo_empty),
        .count(fifo_count)
    );

    task automatic check(input logic condition, input string message);
        if (condition !== 1'b1)
            $fatal(1, "FAIL: %s", message);
    endtask

    task automatic cycle;
        @(posedge clk);
        #1;
    endtask

    initial begin
        alu_a = 0;
        alu_b = 0;
        alu_operation = 0;
        reg_enable = 0;
        reg_data_in = 0;
        serial_in = 0;
        ram_write_enable = 0;
        ram_read_enable = 0;
        ram_write_address = 0;
        ram_read_address = 0;
        ram_data_in = 0;
        fifo_write_enable = 0;
        fifo_read_enable = 0;
        fifo_data_in = 0;

        reset = 1;
        cycle();
        check(reg_data_out == 0 && ram_data_out == 0 && fifo_data_out == 0,
              "synchronous reset");
        check(fifo_empty && !fifo_full && fifo_count == 0, "FIFO reset state");
        reset = 0;

        alu_a = 8'hff;
        alu_b = 8'h01;
        alu_operation = 3'b000;
        #1;
        check(alu_result == 0 && alu_carry && alu_zero && !alu_overflow,
              "ALU addition carry and zero flags");
        alu_a = 8'h7f;
        alu_b = 8'h01;
        #1;
        check(alu_result == 8'h80 && alu_overflow, "ALU signed addition overflow");
        alu_a = 8'h0f;
        alu_b = 8'h03;
        alu_operation = 3'b010;
        #1;
        check(alu_result == 8'h03, "ALU bitwise AND");
        alu_operation = 3'b101;
        alu_b = 8'h02;
        #1;
        check(alu_result == 8'h3c, "ALU shift left");

        @(negedge clk);
        reg_enable = 1;
        reg_data_in = 8'ha5;
        cycle();
        check(reg_data_out == 8'ha5, "register loads when enabled");
        @(negedge clk);
        reg_enable = 0;
        reg_data_in = 8'h5a;
        cycle();
        check(reg_data_out == 8'ha5, "register holds when disabled");

        @(negedge clk);
        serial_in = 1;
        cycle();
        check(!detected, "FSM partial sequence");
        @(negedge clk);
        serial_in = 0;
        cycle();
        @(negedge clk);
        serial_in = 1;
        cycle();
        @(negedge clk);
        serial_in = 1;
        cycle();
        check(detected, "FSM detects 1011");
        @(negedge clk);
        serial_in = 0;
        cycle();
        check(!detected, "FSM detection is a one-cycle pulse");

        @(negedge clk);
        ram_write_enable = 1;
        ram_write_address = 4'h3;
        ram_data_in = 8'hc7;
        ram_read_enable = 1;
        ram_read_address = 4'h3;
        cycle();
        check(ram_data_out == 8'hc7, "RAM write-through on same-address read");
        @(negedge clk);
        ram_write_enable = 0;
        ram_read_enable = 0;
        cycle();
        check(ram_data_out == 8'hc7, "RAM output holds without read enable");
        @(negedge clk);
        ram_read_enable = 1;
        cycle();
        check(ram_data_out == 8'hc7, "RAM synchronous read");

        @(negedge clk);
        ram_read_enable = 0;
        fifo_write_enable = 1;
        fifo_data_in = 8'h11;
        cycle();
        @(negedge clk);
        fifo_data_in = 8'h22;
        cycle();
        @(negedge clk);
        fifo_data_in = 8'h33;
        cycle();
        @(negedge clk);
        fifo_data_in = 8'h44;
        cycle();
        check(fifo_full && fifo_count == FIFO_DEPTH, "FIFO reaches full");
        @(negedge clk);
        fifo_data_in = 8'h55;
        cycle();
        check(fifo_count == FIFO_DEPTH, "FIFO rejects write while full");
        @(negedge clk);
        fifo_write_enable = 0;
        fifo_read_enable = 1;
        cycle();
        check(fifo_data_out == 8'h11 && fifo_count == 3, "FIFO reads in order");
        @(negedge clk);
        fifo_read_enable = 0;
        fifo_write_enable = 1;
        fifo_data_in = 8'h55;
        cycle();
        check(fifo_full && fifo_count == FIFO_DEPTH, "FIFO wraps write pointer");
        @(negedge clk);
        fifo_write_enable = 0;
        fifo_read_enable = 1;
        cycle();
        check(fifo_data_out == 8'h22, "FIFO preserves order after pointer wrap");
        @(negedge clk);
        cycle();
        check(fifo_data_out == 8'h33, "FIFO second queued value");
        @(negedge clk);
        cycle();
        check(fifo_data_out == 8'h44, "FIFO third queued value");
        @(negedge clk);
        cycle();
        check(fifo_data_out == 8'h55 && fifo_empty && fifo_count == 0,
              "FIFO drains and reaches empty");
        @(negedge clk);
        cycle();
        check(fifo_empty && fifo_count == 0, "FIFO rejects read while empty");

        $display("PASS: all digital design lab checks passed");
        $finish;
    end
endmodule
