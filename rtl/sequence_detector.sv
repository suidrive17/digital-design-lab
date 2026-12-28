module sequence_detector_1011 (
    input  logic clk,
    input  logic reset,
    input  logic serial_in,
    output logic detected
);
    typedef enum logic [2:0] {
        IDLE,
        GOT_1,
        GOT_10,
        GOT_101,
        DETECTED
    } state_t;

    state_t state, next_state;

    always_comb begin
        next_state = IDLE;
        case (state)
            IDLE:      next_state = serial_in ? GOT_1 : IDLE;
            GOT_1:     next_state = serial_in ? GOT_1 : GOT_10;
            GOT_10:    next_state = serial_in ? GOT_101 : IDLE;
            GOT_101:   next_state = serial_in ? DETECTED : GOT_10;
            DETECTED:  next_state = serial_in ? GOT_1 : GOT_10;
            default:   next_state = IDLE;
        endcase
    end

    always_ff @(posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    assign detected = (state == DETECTED);
endmodule
