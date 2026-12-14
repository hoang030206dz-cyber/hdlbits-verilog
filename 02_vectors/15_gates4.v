// Bai 15: Four-input gates - https://hdlbits.01xz.net/wiki/Gates4
// Yeu cau: AND, OR, XOR ca 4 bit cua `in[3:0]` ra out_and, out_or, out_xor.

module top_module(
    input [3:0] in,
    output out_and,
    output out_or,
    output out_xor
);

     assign out_and = &in;
    assign out_or  = |in;
    assign out_xor = ^in;
// TODO: viet code cua ban o day

endmodule
