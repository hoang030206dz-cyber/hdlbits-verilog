// Bai 19: More replication - https://hdlbits.01xz.net/wiki/Vector5
// Yeu cau: So sanh bang (XNOR) du 25 cap cua (a, b, c, d, e):
//          out[24:20] so a voi a..e, ..., out[4:0] so e voi a..e.

module top_module (
    input a, b, c, d, e,
    output [24:0] out
);
    assign out = ~({{5{a}},{5{b}}, {5{c}}, {5{d}}, {5{e}}} ^ {5{a, b, c, d, e}});
    
    // TODO: viet code cua ban o day

endmodule
