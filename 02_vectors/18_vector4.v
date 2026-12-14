// Bai 18: Replication operator - https://hdlbits.01xz.net/wiki/Vector4
// Yeu cau: Mo rong dau (sign-extend) so 8-bit `in` thanh 32-bit `out`.

module top_module (
    input [7:0] in,
    output [31:0] out
);

  assign out = {24in[7], in};  // TODO: viet code cua ban o day

endmodule
