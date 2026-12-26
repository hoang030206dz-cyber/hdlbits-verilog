`timescale 1ns/1ps

module add_sub_8bit_tb;
    reg  [7:0] a, b;
    reg        sub;
    wire [7:0] result;
    wire       cout, overflow;

    integer pass_count = 0;
    integer fail_count = 0;
    integer seed = 32'h20261226;
    integer i;

    add_sub_8bit dut (
        .a(a),
        .b(b),
        .sub(sub),
        .result(result),
        .cout(cout),
        .overflow(overflow)
    );

    task check;
        input [7:0] ta;
        input [7:0] tb;
        input       tsub;
        reg   [7:0] b_eff;
        reg   [8:0] exp_full;
        reg   [7:0] exp_res;
        reg         exp_cout;
        reg         exp_ovf;
        begin
            a   = ta;
            b   = tb;
            sub = tsub;
            #1;

            b_eff    = tsub ? ~tb : tb;
            exp_full = {1'b0, ta} + {1'b0, b_eff} + tsub;
            exp_res  = exp_full[7:0];
            exp_cout = exp_full[8];
            exp_ovf  = (ta[7] == b_eff[7]) && (exp_res[7] != ta[7]);

            // Dung !== de bat ca trang thai X / Z
            if (result !== exp_res || cout !== exp_cout || overflow !== exp_ovf) begin
                $display("FAIL: a=%0d(8'h%02h) b=%0d(8'h%02h) sub=%0b | got res=8'h%02h cout=%0b V=%0b | exp res=8'h%02h cout=%0b V=%0b",
                         $signed(ta), ta, $signed(tb), tb, tsub,
                         result, cout, overflow,
                         exp_res, exp_cout, exp_ovf);
                fail_count = fail_count + 1;
            end else begin
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        // 1. Cac truong hop bien (corner cases)
        check(8'd0,    8'd0,    1'b0);
        check(8'd127,  8'd1,    1'b0); // +127 + 1 -> tran duong
        check(8'h80,   8'hFF,   1'b0); // -128 + (-1) -> tran am
        check(8'hFF,   8'd1,    1'b0); // -1 + 1 = 0 (cout=1, V=0)
        check(8'd100,  8'd50,   1'b0); // tran duong
        check(-8'sd100,-8'sd50, 1'b0); // tran am
        check(8'd127,  -8'sd128,1'b0); // khac dau, khong tran
        check(8'd0,    8'h80,   1'b1); // 0 - (-128) = +128 -> tran
        check(8'h80,   8'd1,    1'b1); // -128 - 1 -> tran am
        check(8'h80,   8'h80,   1'b1); // -128 - (-128) = 0 (V=0)
        check(8'd50,   8'd100,  1'b1); // 50 - 100 = -50
        check(8'd0,    8'd0,    1'b1);

        // 2. Kiem thu 120 cap so ngau nhien (60 cong + 60 tru)
        for (i = 0; i < 60; i = i + 1) begin
            check($random(seed), $random(seed), 1'b0);
            check($random(seed), $random(seed), 1'b1);
        end

        $display("========================================");
        $display("TOTAL=%0d | PASS=%0d | FAIL=%0d", pass_count + fail_count, pass_count, fail_count);
        $display("========================================");
        if (fail_count !== 0)
            $fatal(1, "Testbench FAILED!");
        $finish;
    end
endmodule
