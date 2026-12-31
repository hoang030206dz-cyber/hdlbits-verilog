`timescale 1ns/1ps

// Datapath cho bo nhan tuan tu khong dau 8-bit x 8-bit -> 16-bit (shift-and-add)
module mult_datapath (
    input             clk,
    input             rst,
    input      [7:0]  a,          // multiplicand (so bi nhan)
    input      [7:0]  b,          // multiplier   (so nhan)
    input             load,
    input             shift_add,
    output            cnt_done,
    output reg [15:0] product
);
    reg [7:0] mplicand;
    reg [2:0] count;

    // Tong 9-bit de khong bao gio mat bit carry (255 + 255 = 510 <= 511)
    wire [8:0] sum9 = product[0]
        ? ({1'b0, product[15:8]} + {1'b0, mplicand})
        : {1'b0, product[15:8]};

    always @(posedge clk) begin
        if (rst) begin
            mplicand <= 8'd0;
            product  <= 16'd0;
            count    <= 3'd0;
        end else if (load) begin
            mplicand <= a;
            product  <= {8'd0, b};
            count    <= 3'd0;
        end else if (shift_add) begin
            product <= {sum9, product[7:1]};
            count   <= count + 3'd1;
        end
    end

    assign cnt_done = (count == 3'd7);
endmodule
