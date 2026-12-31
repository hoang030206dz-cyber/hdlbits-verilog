`timescale 1ns/1ps

module seq_mult_8bit_tb;
    reg         clk   = 1'b0;
    reg         rst   = 1'b0;
    reg         start = 1'b0;
    reg  [7:0]  a     = 8'd0;
    reg  [7:0]  b     = 8'd0;
    wire [15:0] product;
    wire        busy;
    wire        done;

    integer pass_count = 0;
    integer fail_count = 0;
    integer seed       = 32'h20261231;
    integer i;

    seq_mult_8bit dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .a(a),
        .b(b),
        .product(product),
        .busy(busy),
        .done(done)
    );

    always #5 clk = ~clk;

    task reset_dut;
        begin
            @(negedge clk);
            rst   = 1'b1;
            start = 1'b0;
            a     = 8'd0;
            b     = 8'd0;
            @(posedge clk);
            $strobe("[RST  t=%0t] busy=%0b done=%0b product=%0d", $time, busy, done, product);
            #1;
            if (busy !== 1'b0 || done !== 1'b0 || product !== 16'd0) begin
                $display("FAIL RESET: busy=%0b done=%0b product=%0d", busy, done, product);
                fail_count = fail_count + 1;
            end else begin
                pass_count = pass_count + 1;
            end
            @(negedge clk);
            rst = 1'b0;
        end
    endtask

    task run_mult;
        input [7:0] ta;
        input [7:0] tb;
        input       verbose;
        reg  [15:0] exp_prod;
        integer     cycles;
        begin
            exp_prod = ta * tb;

            @(negedge clk);
            a     = ta;
            b     = tb;
            start = 1'b1;
            @(posedge clk);
            if (verbose)
                $strobe("[LOAD t=%0t] a=%0d b=%0d busy=%0b done=%0b", $time, ta, tb, busy, done);

            @(negedge clk);
            start = 1'b0;

            cycles = 0;
            #1;
            while (done !== 1'b1 && cycles < 12) begin
                @(posedge clk);
                #1;
                cycles = cycles + 1;
            end

            // $strobe lay gia tri cuoi time step sau khi NBA cap nhat xong
            if (verbose) begin
                $strobe("[DONE t=%0t] %0d x %0d = %0d (exp=%0d) busy=%0b done=%0b",
                        $time, ta, tb, product, exp_prod, busy, done);
                #1;
            end

            if (done !== 1'b1 || busy !== 1'b0 || product !== exp_prod) begin
                $display("FAIL: %0d x %0d | got prod=%0d(16'h%04h) busy=%0b done=%0b | exp=%0d",
                         ta, tb, product, product, busy, done, exp_prod);
                fail_count = fail_count + 1;
            end else begin
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        reset_dut;

        // 1. Cac truong hop bien (corner cases)
        run_mult(8'd0,   8'd0,   1'b1);
        run_mult(8'd0,   8'd255, 1'b0);
        run_mult(8'd255, 8'd0,   1'b0);
        run_mult(8'd1,   8'd255, 1'b0);
        run_mult(8'd255, 8'd255, 1'b1);
        run_mult(8'd128, 8'd2,   1'b0);
        run_mult(8'hAA,  8'h55,  1'b0);
        run_mult(8'h0F,  8'hF0,  1'b0);

        // 2. Test Socrates #1: giat start + doi a/b khi dang busy (phai bo qua!)
        @(negedge clk);
        a = 8'd25; b = 8'd10; start = 1'b1;
        @(posedge clk);
        @(negedge clk);
        start = 1'b0;
        repeat (3) @(posedge clk);
        @(negedge clk);
        a = 8'd99; b = 8'd99; start = 1'b1; // nhieu giua chung khi busy = 1
        @(posedge clk);
        $strobe("[SOC1 t=%0t] busy=%0b (start khi busy phai bi bo qua)", $time, busy);
        @(negedge clk);
        start = 1'b0;
        #1;
        while (done !== 1'b1) begin
            @(posedge clk);
            #1;
        end
        if (product !== 16'd250) begin
            $display("FAIL SOC1 (start while busy): got=%0d exp=250", product);
            fail_count = fail_count + 1;
        end else begin
            pass_count = pass_count + 1;
        end

        // 3. Test Socrates #2: giat Reset on-the-fly giua phep nhan
        @(negedge clk);
        a = 8'd123; b = 8'd45; start = 1'b1;
        @(posedge clk);
        @(negedge clk);
        start = 1'b0;
        repeat (4) @(posedge clk);
        reset_dut; // giat reset ngay giua chung
        run_mult(8'd7, 8'd9, 1'b1); // phai chay sach ra 63

        // 4. Test Socrates #3: kich start back-to-back ngay chu ky done = 1
        @(negedge clk);
        a = 8'd13; b = 8'd11; start = 1'b1;
        @(posedge clk);
        @(negedge clk);
        start = 1'b0;
        #1;
        while (done !== 1'b1) begin
            @(posedge clk);
            #1;
        end
        $strobe("[SOC3 t=%0t] done=%0b prod=%0d (exp=143)", $time, done, product);
        if (product !== 16'd143) begin
            $display("FAIL SOC3a: got=%0d exp=143", product);
            fail_count = fail_count + 1;
        end else begin
            pass_count = pass_count + 1;
        end
        // Kich start ngay tai chu ky done = 1 cho phep nhan tiep theo
        @(negedge clk);
        a = 8'd17; b = 8'd19; start = 1'b1;
        @(posedge clk);
        @(negedge clk);
        start = 1'b0;
        #1;
        while (done !== 1'b1) begin
            @(posedge clk);
            #1;
        end
        $strobe("[SOC3 t=%0t] done=%0b prod=%0d (exp=323)", $time, done, product);
        if (product !== 16'd323) begin
            $display("FAIL SOC3b: got=%0d exp=323", product);
            fail_count = fail_count + 1;
        end else begin
            pass_count = pass_count + 1;
        end

        // 5. 40 cap so ngau nhien
        for (i = 0; i < 40; i = i + 1) begin
            run_mult($random(seed), $random(seed), 1'b0);
        end

        $display("========================================");
        $display("TOTAL=%0d | PASS=%0d | FAIL=%0d", pass_count + fail_count, pass_count, fail_count);
        $display("========================================");
        if (fail_count !== 0)
            $fatal(1, "Sequential Multiplier Testbench FAILED!");
        $finish;
    end
endmodule
