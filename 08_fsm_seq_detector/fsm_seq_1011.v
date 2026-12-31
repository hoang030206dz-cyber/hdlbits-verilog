`timescale 1ns/1ps

// Moore FSM do chuoi chong lap (overlapping) "1011"
// Chuan 2-always, dam bao 0 Latch:
//   - Always 1 (tuan tu): cap nhat thanh ghi trang thai state
//   - Always 2 (to hop) : tinh next_state co gia tri mac dinh + default
module fsm_seq_1011 (
    input  clk,
    input  rst,       // synchronous active-high reset
    input  in,
    output detected
);
    localparam [2:0]
        S0    = 3'd0, // chua khop
        S1    = 3'd1, // da khop "1"
        S10   = 3'd2, // da khop "10"
        S101  = 3'd3, // da khop "101"
        S1011 = 3'd4; // da khop "1011" -> detected = 1

    reg [2:0] state, next_state;

    // Always 1: Thanh ghi trang thai (Sequential)
    always @(posedge clk) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    // Always 2: Logic chuyen trang thai (Combinational - 0 Latch)
    always @(*) begin
        next_state = S0; // gia tri mac dinh chong Latch
        case (state)
            S0:    next_state = in ? S1    : S0;
            S1:    next_state = in ? S1    : S10;
            S10:   next_state = in ? S101  : S0;
            S101:  next_state = in ? S1011 : S10;
            S1011: next_state = in ? S1    : S10;
            default: next_state = S0;
        endcase
    end

    // Ngo ra Moore: chi phu thuoc state
    assign detected = (state == S1011);
endmodule
