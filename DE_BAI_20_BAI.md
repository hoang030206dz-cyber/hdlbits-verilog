# 20 bài Verilog cơ bản đầu tiên (HDLBits)

## Cách làm bài
1. Mở file `.v` tương ứng trong thư mục `00_getting_started/`, `01_basics/`, `02_vectors/`, `03_modules/`.
2. Viết code của bạn vào đúng chỗ `// TODO: viết code của bạn ở đây` *(không đổi tên `module top_module` hay tên/độ rộng cổng)*.
3. Lưu file (`Ctrl + S`), copy toàn bộ nội dung dán vào link HDLBits của bài đó -> bấm **Submit**.
4. Thấy **`Status: Success!`** thì đánh dấu `[x]` vào checklist bên dưới.
5. Xong mỗi phần, mở **Ubuntu** tại `/mnt/d/học fpga/hdlbits-verilog` và đẩy lên GitHub:
   ```bash
   git add 00_getting_started 01_basics
   git commit -m "Complete Getting Started and Basics"
   git push
   ```
   *(Nên `git add` đúng file hoặc thư mục đã làm xong thay vì `git add .` để tránh đẩy các file `TODO` chưa làm.)*

---

## Phần A — Getting Started (2 bài)

- [ ] **Bài 01 — Step one** · File: `00_getting_started/01_step_one.v` · Nộp: https://hdlbits.01xz.net/wiki/Step_one
  - Cổng: `output one`
  - Yêu cầu: Không có ngõ vào; ngõ ra `one` luôn xuất mức logic **`1`**.

- [ ] **Bài 02 — Output Zero** · File: `00_getting_started/02_zero.v` · Nộp: https://hdlbits.01xz.net/wiki/Zero
  - Cổng: `output zero`
  - Yêu cầu: Không có ngõ vào; ngõ ra `zero` luôn xuất mức logic **`0`**.

---

## Phần B — Verilog Language → Basics (8 bài)

- [ ] **Bài 03 — Simple wire** · File: `01_basics/03_wire.v` · Nộp: https://hdlbits.01xz.net/wiki/Wire
  - Cổng: `input in, output out`
  - Yêu cầu: Nối thẳng dây từ `in` sang `out`.

- [ ] **Bài 04 — Four wires** · File: `01_basics/04_wire4.v` · Nộp: https://hdlbits.01xz.net/wiki/Wire4
  - Cổng: `input a, b, c, output w, x, y, z`
  - Yêu cầu: Nối 4 dây theo đúng cặp:
    - `a -> w`
    - `b -> x`
    - `b -> y`
    - `c -> z`

- [ ] **Bài 05 — Inverter** · File: `01_basics/05_notgate.v` · Nộp: https://hdlbits.01xz.net/wiki/Notgate
  - Cổng: `input in, output out`
  - Yêu cầu: Tạo cổng **NOT** (`out` là đảo bit của `in`).

- [ ] **Bài 06 — AND gate** · File: `01_basics/06_andgate.v` · Nộp: https://hdlbits.01xz.net/wiki/Andgate
  - Cổng: `input a, input b, output out`
  - Yêu cầu: Tạo cổng **AND** 2 ngõ vào `a`, `b` ra `out`.

- [ ] **Bài 07 — NOR gate** · File: `01_basics/07_norgate.v` · Nộp: https://hdlbits.01xz.net/wiki/Norgate
  - Cổng: `input a, input b, output out`
  - Yêu cầu: Tạo cổng **NOR** 2 ngõ vào `a`, `b` ra `out` (OR hai ngõ vào rồi đảo bit).

- [ ] **Bài 08 — XNOR gate** · File: `01_basics/08_xnorgate.v` · Nộp: https://hdlbits.01xz.net/wiki/Xnorgate
  - Cổng: `input a, input b, output out`
  - Yêu cầu: Tạo cổng **XNOR** 2 ngõ vào `a`, `b` ra `out` (ra `1` khi `a` và `b` giống nhau).

- [ ] **Bài 09 — Declaring wires** · File: `01_basics/09_wire_decl.v` · Nộp: https://hdlbits.01xz.net/wiki/Wire_decl
  - Cổng: `input a, input b, input c, input d, output out, output out_n`
  - Yêu cầu: Khai báo dây trung gian `wire` bên trong module để nối mạch 2 tầng:
    ```text
    a --\
         [AND] --(dây 1)--\
    b --/                  [OR] --+--> out
    c --\                  /      |
         [AND] --(dây 2)--/       +--> [NOT] --> out_n
    d --/
    ```

- [ ] **Bài 10 — 7458 chip** · File: `01_basics/10_7458.v` · Nộp: https://hdlbits.01xz.net/wiki/7458
  - Cổng: `input p1a, p1b, p1c, p1d, p1e, p1f, output p1y, input p2a, p2b, p2c, p2d, output p2y`
  - Yêu cầu: Mô phỏng IC 7458 gồm 2 nhánh độc lập (khai báo `wire` trung gian cho dễ đọc):
    - `p1y`: OR của 2 cổng **AND 3 ngõ vào**: `(p1a, p1b, p1c)` và `(p1d, p1e, p1f)`.
    - `p2y`: OR của 2 cổng **AND 2 ngõ vào**: `(p2a, p2b)` và `(p2c, p2d)`.

---

## Phần C — Verilog Language → Vectors (9 bài)

- [ ] **Bài 11 — Vectors** · File: `02_vectors/11_vector0.v` · Nộp: https://hdlbits.01xz.net/wiki/Vector0
  - Cổng: `input wire [2:0] vec, output wire [2:0] outv, output wire o2, output wire o1, output wire o0`
  - Yêu cầu: Nối nguyên bus 3-bit `vec` ra `outv`, đồng thời tách từng bit: bit `2` -> `o2`, bit `1` -> `o1`, bit `0` -> `o0`.

- [ ] **Bài 12 — Vectors in more detail** · File: `02_vectors/12_vector1.v` · Nộp: https://hdlbits.01xz.net/wiki/Vector1
  - Cổng: `input wire [15:0] in, output wire [7:0] out_hi, output wire [7:0] out_lo`
  - Yêu cầu: Tách giá trị 16-bit `in` thành 2 byte:
    - 8 bit cao `[15:8]` -> `out_hi`
    - 8 bit thấp `[7:0]` -> `out_lo`

- [ ] **Bài 13 — Vector part select** · File: `02_vectors/13_vector2.v` · Nộp: https://hdlbits.01xz.net/wiki/Vector2
  - Cổng: `input [31:0] in, output [31:0] out`
  - Yêu cầu: Đảo ngược thứ tự **4 byte** của từ 32-bit *(giữ nguyên thứ tự bit trong mỗi byte)*:
    - Ví dụ: `in = Aaaaaaaa_Bbbbbbbb_Cccccccc_Dddddddd` -> `out = Dddddddd_Cccccccc_Bbbbbbbb_Aaaaaaaa`.

- [ ] **Bài 14 — Bitwise operators** · File: `02_vectors/14_vectorgates.v` · Nộp: https://hdlbits.01xz.net/wiki/Vectorgates
  - Cổng: `input [2:0] a, input [2:0] b, output [2:0] out_or_bitwise, output out_or_logical, output [5:0] out_not`
  - Yêu cầu:
    - `out_or_bitwise`: OR theo **từng bit** của `a` và `b`.
    - `out_or_logical`: OR **logic** của `a` và `b` (1 bit).
    - `out_not`: 3 bit cao `out_not[5:3]` là đảo bit của **`b`**; 3 bit thấp `out_not[2:0]` là đảo bit của **`a`**.

- [ ] **Bài 15 — Four-input gates** · File: `02_vectors/15_gates4.v` · Nộp: https://hdlbits.01xz.net/wiki/Gates4
  - Cổng: `input [3:0] in, output out_and, output out_or, output out_xor`
  - Yêu cầu: Tính lần lượt **AND**, **OR**, **XOR** của cả 4 bit trong `in[3:0]`. *(Gợi ý: thử dùng toán tử reduction `&`, `|`, `^`.)*

- [ ] **Bài 16 — Vector concatenation operator** · File: `02_vectors/16_vector3.v` · Nộp: https://hdlbits.01xz.net/wiki/Vector3
  - Cổng: `input [4:0] a, b, c, d, e, f, output [7:0] w, x, y, z`
  - Yêu cầu: Ghép 6 vector 5-bit theo thứ tự `a, b, c, d, e, f` (30 bit), nối thêm hai bit `1` (`2'b11`) ở phía cuối bên phải (LSB) để thành 32 bit, rồi chia đều ra bốn ngõ ra 8-bit `w` (cao nhất), `x`, `y`, `z` (thấp nhất).

- [ ] **Bài 17 — Vector reversal 1** · File: `02_vectors/17_vectorr.v` · Nộp: https://hdlbits.01xz.net/wiki/Vectorr
  - Cổng: `input [7:0] in, output [7:0] out`
  - Yêu cầu: Đảo ngược thứ tự từng **bit** của `in[7:0]` (`in[0]` ra `out[7]`, `in[1]` ra `out[6]`, ..., `in[7]` ra `out[0]`).

- [ ] **Bài 18 — Replication operator** · File: `02_vectors/18_vector4.v` · Nộp: https://hdlbits.01xz.net/wiki/Vector4
  - Cổng: `input [7:0] in, output [31:0] out`
  - Yêu cầu: Mở rộng dấu (**sign-extend**) số 8-bit `in` lên 32-bit: lặp lại bit dấu `in[7]` đúng 24 lần ở phía bên trái, ghép với 8 bit gốc `in` ở bên phải.

- [ ] **Bài 19 — More replication** · File: `02_vectors/19_vector5.v` · Nộp: https://hdlbits.01xz.net/wiki/Vector5
  - Cổng: `input a, b, c, d, e, output [24:0] out`
  - Yêu cầu: So sánh bằng từng cặp (ra `1` nếu 2 bit giống nhau, `0` nếu khác nhau — tức XNOR) cho đủ 25 cặp của 5 bit `a, b, c, d, e`:
    - `out[24:20]`: so `a` lần lượt với `a, b, c, d, e`
    - `out[19:15]`: so `b` lần lượt với `a, b, c, d, e`
    - `out[14:10]`: so `c` lần lượt với `a, b, c, d, e`
    - `out[9:5]`: so `d` lần lượt với `a, b, c, d, e`
    - `out[4:0]`: so `e` lần lượt với `a, b, c, d, e`
  - *(Gợi ý: tạo 2 vector 25-bit bằng toán tử lặp `{n{...}}` rồi XNOR hai vector đó.)*

---

## Phần D — Mở đầu Modules: Hierarchy (1 bài cho tròn 20)

- [ ] **Bài 20 — Modules** · File: `03_modules/20_module.v` · Nộp: https://hdlbits.01xz.net/wiki/Module
  - Cổng: `input a, input b, output out`
  - Yêu cầu: Trên HDLBits có sẵn module con khai báo là:
    ```verilog
    module mod_a ( input in1, input in2, output out );
    ```
    Hãy gọi (instantiate) `mod_a` bên trong `top_module` và nối `a -> in1`, `b -> in2`, `out -> out` *(nên nối theo tên cổng `.in1(...)`, `.in2(...)`, `.out(...)`)*.
