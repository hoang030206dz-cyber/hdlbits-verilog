// Bai 13: Vector part select - https://hdlbits.01xz.net/wiki/Vector2
// Yeu cau: Dao thu tu 4 byte cua tu 32-bit `in` (giu nguyen bit trong moi byte).

module top_module(
    input [31:0] in,
    output [31:0] out
);
assign out = {[7:0] in, [15:8] in, [23:16] in, [31:24] in};
    // TODO: viet code cua ban o day

endmodule
