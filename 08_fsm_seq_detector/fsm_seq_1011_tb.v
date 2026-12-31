`timescale 1ns/1ps

module fsm_seq_1011_tb;
    reg  clk = 1'b0;
    reg  rst = 1'b0;
    reg  in  = 1'b0;
    wire detected;

    // Mo hinh tham chieu (golden model) de self-check
    localparam [2:0]
        S0    = 3'd0,
        S1    = 3'd1,
        S10   = 3'd2,
        S101  = 3'd3,
        S1011 = 3'd4;

    reg [2:0] exp_state = S0;
    reg       exp_det;

    integer pass_count = 0;
    integer fail_count = 0;
    integer det_count  = 0;
    integer seed       = 32'h20261231;
    integer i;

    fsm_seq_1011 dut (
        .clk(clk),
        .rst(rst),
        .in(in),
        .detected(detected)
    );

    always #5 clk = ~clk;

    task step;
        input tin;
        input trst;
        reg [2:0] next_exp;
        begin
            // Lai ngo vao o negedge de tranh race condition tai posedge
            @(negedge clk);
            in  = tin;
            rst = trst;

            // Tinh trang thai ky vong cua golden model
            if (trst) begin
                next_exp = S0;
            end else begin
                case (exp_state)
                    S0:      next_exp = tin ? S1    : S0;
                    S1:      next_exp = tin ? S1    : S10;
                    S10:     next_exp = tin ? S101  : S0;
                    S101:    next_exp = tin ? S1011 : S10;
                    S1011:   next_exp = tin ? S1    : S10;
                    default: next_exp = S0;
                endcase
            end

            @(posedge clk);
            #1;
            exp_state = next_exp;
            exp_det   = (exp_state == S1011);
            if (detected === 1'b1)
                det_count = det_count + 1;

            // Dung !== de bat ca trang thai X / Z
            if (detected !== exp_det) begin
                $display("FAIL t=%0t | rst=%0b in=%0b | got det=%0b | exp det=%0b (exp_state=%0d)",
                         $time, trst, tin, detected, exp_det, exp_state);
                fail_count = fail_count + 1;
            end else begin
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        // 1. Reset khoi tao
        step(1'b0, 1'b1);
        step(1'b1, 1'b1);

        // 2. Kich ban binh thuong: 1011
        step(1'b1, 1'b0);
        step(1'b0, 1'b0);
        step(1'b1, 1'b0);
        step(1'b1, 1'b0); // -> detected = 1

        // 3. Kich ban chong lap (overlapping): 1011011 (phat hien 2 lan)
        step(1'b0, 1'b0);
        step(1'b1, 1'b0);
        step(1'b1, 1'b0); // -> detected = 1

        // 4. Reset on-the-fly #1: giat Reset giua chuoi "101" ngay truoc bit cuoi
        step(1'b1, 1'b0);
        step(1'b0, 1'b0);
        step(1'b1, 1'b0); // dang o S101
        step(1'b1, 1'b1); // GIAT RESET! Du in=1 cung khong duoc bao detected
        step(1'b1, 1'b0); // nha reset -> bat dau lai tu S0->S1 (khong detected)
        step(1'b0, 1'b0);
        step(1'b1, 1'b0);
        step(1'b1, 1'b0); // -> detected = 1

        // 5. Reset on-the-fly #2: giat Reset ngay khi detected dang = 1
        step(1'b0, 1'b1); // phai lap tuc ve S0, detected = 0

        // 6. Nhieu mau gan dung (10101011)
        step(1'b1, 1'b0);
        step(1'b0, 1'b0);
        step(1'b1, 1'b0);
        step(1'b0, 1'b0);
        step(1'b1, 1'b0);
        step(1'b0, 1'b0);
        step(1'b1, 1'b0);
        step(1'b1, 1'b0); // -> detected = 1

        // 7. 60 chu ky ngau nhien, co giat Reset on-the-fly ngau nhien
        for (i = 0; i < 60; i = i + 1) begin
            step($random(seed) & 1, (($random(seed) & 7) == 0));
        end

        $display("========================================");
        $display("TOTAL=%0d | PASS=%0d | FAIL=%0d | DETECTED=%0d",
                 pass_count + fail_count, pass_count, fail_count, det_count);
        $display("========================================");
        if (fail_count !== 0)
            $fatal(1, "FSM Testbench FAILED!");
        $finish;
    end
endmodule
