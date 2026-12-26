// Bo cong-tru 8-bit so bu 2 co co tran so co dau V (overflow)
// sub = 0: result = a + b
// sub = 1: result = a - b = a + (~b) + 1
module add_sub_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input        sub,
    output [7:0] result,
    output       cout,
    output       overflow
);
    wire [7:0] b_eff = b ^ {8{sub}};

    assign {cout, result} = a + b_eff + sub;
    assign overflow       = (a[7] == b_eff[7]) && (result[7] != a[7]);
endmodule
