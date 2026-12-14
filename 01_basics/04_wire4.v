// Bai 04: Four wires - https://hdlbits.01xz.net/wiki/Wire4
// Yeu cau: Noi a->w, b->x, b->y, c->z.

module top_module(
    input a, b, c,
    output w, x, y, z
);

   assign w = a;
   assign x = b;
   assign y = b;
   assign z = c;      // TODO: viet code cua ban o day

endmodule
