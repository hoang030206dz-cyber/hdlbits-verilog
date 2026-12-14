// Bai 12: Vectors in more detail - https://hdlbits.01xz.net/wiki/Vector1
// Yeu cau: Tach 16-bit `in` thanh byte cao [15:8] -> out_hi va byte thap [7:0] -> out_lo.
`default_nettype none

module top_module(
    input wire [15:0] in,
    output wire [7:0] out_hi,
    output wire [7:0] out_lo
);

   out_hi = [15:8] in;
   out_lo = [7:0] in; // TODO: viet code cua ban o day

endmodule
