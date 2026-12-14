// Bai 14: Bitwise operators - https://hdlbits.01xz.net/wiki/Vectorgates
// Yeu cau: out_or_bitwise = OR tung bit; out_or_logical = OR logic;
//          out_not[5:3] = dao bit cua b; out_not[2:0] = dao bit cua a.

module top_module(
    input [2:0] a,
    input [2:0] b,
    output [2:0] out_or_bitwise,
    output out_or_logical,
    output [5:0] out_not
);

    assign out_or_bitwise = a | b;
    assign out_or_logical = a || b;
    assign out_not = {~a, ~b};
    // TODO: viet code cua ban o day

endmodule
