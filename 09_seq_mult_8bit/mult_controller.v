`timescale 1ns/1ps

// Control Unit cho bo nhan tuan tu 8-bit (chuan 2-always, 0 Latch)
module mult_controller (
    input      clk,
    input      rst,        // synchronous active-high reset
    input      start,
    input      cnt_done,   // tu Datapath bao da du 8 chu ky (count == 7)
    output reg load,
    output reg shift_add,
    output reg busy,
    output reg done
);
    localparam [1:0]
        S_IDLE = 2'd0,
        S_RUN  = 2'd1,
        S_DONE = 2'd2;

    reg [1:0] state, next_state;

    // Always 1: Thanh ghi trang thai
    always @(posedge clk) begin
        if (rst)
            state <= S_IDLE;
        else
            state <= next_state;
    end

    // Always 2: Logic chuyen trang thai + ngo ra dieu khien (0 Latch)
    always @(*) begin
        next_state = S_IDLE;
        load       = 1'b0;
        shift_add  = 1'b0;
        busy       = 1'b0;
        done       = 1'b0;

        case (state)
            S_IDLE: begin
                if (start) begin
                    load       = 1'b1;
                    next_state = S_RUN;
                end else begin
                    next_state = S_IDLE;
                end
            end

            S_RUN: begin
                busy      = 1'b1;
                shift_add = 1'b1;
                if (cnt_done)
                    next_state = S_DONE;
                else
                    next_state = S_RUN;
            end

            S_DONE: begin
                done = 1'b1;
                if (start) begin
                    load       = 1'b1; // ho tro nhan back-to-back
                    next_state = S_RUN;
                end else begin
                    next_state = S_IDLE;
                end
            end

            default: begin
                next_state = S_IDLE;
            end
        endcase
    end
endmodule
