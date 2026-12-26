module fadd(
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | ((a | b) & cin);
endmodule

module top_module (
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum
);
    wire c0, c1, c2; // 3 day nho trung gian rieng biet

    fadd f00(.a(x[0]), .b(y[0]), .cin(1'b0), .sum(sum[0]), .cout(c0));
    fadd f01(.a(x[1]), .b(y[1]), .cin(c0),   .sum(sum[1]), .cout(c1));
    fadd f02(.a(x[2]), .b(y[2]), .cin(c1),   .sum(sum[2]), .cout(c2));
    fadd f03(.a(x[3]), .b(y[3]), .cin(c2),   .sum(sum[3]), .cout(sum[4]));
endmodule