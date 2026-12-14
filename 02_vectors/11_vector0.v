// Bai 11: Vectors - https://hdlbits.01xz.net/wiki/Vector0
// Yeu cau: Noi vec -> outv, tach vec[2]->o2, vec[1]->o1, vec[0]->o0.

module top_module (
    input wire [2:0] vec,
    output wire [2:0] outv,
    output wire o2,
    output wire o1,
    output wire o0
);

   assign outv = vec;
   assign {o2,01,o0} = vec; // TODO: viet code cua ban o day

endmodule
