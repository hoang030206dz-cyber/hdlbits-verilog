// Bai 17: Vector reversal 1 - https://hdlbits.01xz.net/wiki/Vectorr
// Yeu cau: Dao nguoc thu tu ca 8 bit cua `in[7:0]` (in[0] -> out[7], ..., in[7] -> out[0]).

module top_module(
    input [7:0] in,
    output [7:0] out
);

   assign out = {in[0], in[1], in[2], in[3], in[4], in[5], in[6], in[7]}; // TODO: viet code cua ban o day

endmodule
