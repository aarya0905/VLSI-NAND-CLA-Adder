`timescale 1ns/1ps

module tb_simd8_post;
  reg [7:0] a, b;
  reg cin, simd;
  wire [7:0] s;
  wire co, co0;
  reg [8:0] exp8;
  reg [4:0] lo, hi;
  integer i, errors;

  simd8_behav dut(.a(a), .b(b), .cin(cin), .simd(simd), .s(s), .cout(co), .cout0(co0));

  initial begin
    errors = 0;
    for (i = 0; i < 262144; i = i + 1) begin
      a = i[7:0]; b = i[15:8]; cin = i[16]; simd = i[17];
      #5;
      if (simd == 0) begin
        exp8 = a + b + cin;
        if ({co, s} != exp8) errors = errors + 1;
      end else begin
        lo = a[3:0] + b[3:0] + cin;
        hi = a[7:4] + b[7:4];
        if ({co0, s[3:0]} != lo || {co, s[7:4]} != hi) errors = errors + 1;
      end
    end
    $display("post synthesis simd8: 262144 cases checked, errors = %0d", errors);
    $finish;
  end
endmodule
