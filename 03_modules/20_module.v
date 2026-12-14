// Bai 20: Modules - https://hdlbits.01xz.net/wiki/Module
// Yeu cau: Goi module con co san `mod_a ( input in1, input in2, output out )`
//          va noi a->in1, b->in2, out->out.

module top_module (
    input a,
    input b,
    output out
);

  mod_a instance1 (
    .in1(a),
    .in2(b),
    .out(out)
  );  // TODO: viet code cua ban o day

endmodule
