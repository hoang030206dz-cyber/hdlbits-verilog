// Bai 16: Vector concatenation operator - https://hdlbits.01xz.net/wiki/Vector3
// Yeu cau: Ghep {a, b, c, d, e, f} (30 bit) + 2 bit 1 (2'b11) o cuoi LSB,
//          chia deu ra 4 byte w (cao nhat), x, y, z (thap nhat).

module top_module (
    input [4:0] a, b, c, d, e, f,
    output [7:0] w, x, y, z
);

    assign { w, x, y, z} = {a, b, c, d, e, f, 2'b11};
    // TODO: viet code cua ban o day

endmodule
