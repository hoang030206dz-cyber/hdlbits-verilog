`timescale 1ns/1ps

// Top module: Bo nhan tuan tu 8-bit tach Controller + Datapath
module seq_mult_8bit (
    input         clk,
    input         rst,
    input         start,
    input  [7:0]  a,
    input  [7:0]  b,
    output [15:0] product,
    output        busy,
    output        done
);
    wire load;
    wire shift_add;
    wire cnt_done;

    mult_controller u_ctrl (
        .clk(clk),
        .rst(rst),
        .start(start),
        .cnt_done(cnt_done),
        .load(load),
        .shift_add(shift_add),
        .busy(busy),
        .done(done)
    );

    mult_datapath u_dp (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .load(load),
        .shift_add(shift_add),
        .cnt_done(cnt_done),
        .product(product)
    );
endmodule
