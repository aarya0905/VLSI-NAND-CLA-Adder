`timescale 1ns/1ps

module tb_simd8;
  reg [7:0] a, b;
  reg cin, simd;
  wire [7:0] s1, s2;
  wire co1, co2, x1, x2;
  reg [8:0] exp8;
  reg [4:0] lo, hi;
  integer i, errors;

  simd8_behav dut1(a, b, cin, simd, s1, co1, x1);
  simd8_nand  dut2(a, b, cin, simd, s2, co2, x2);

  initial begin
    $dumpfile("tb_simd8.vcd");
    $dumpvars(1, tb_simd8);
    errors = 0;

    simd = 0; a = 8'hFF; b = 8'h00; cin = 1; #40;
    simd = 1; a = 8'hFF; b = 8'h00; cin = 1; #40;
    simd = 0; a = 8'h0F; b = 8'h01; cin = 0; #40;
    simd = 1; a = 8'h0F; b = 8'h01; cin = 0; #40;
    $dumpoff;

    for (i = 0; i < 262144; i = i + 1) begin
      a = i[7:0]; b = i[15:8]; cin = i[16]; simd = i[17];
      #40;
      if (simd == 0) begin
        exp8 = a + b + cin;
        if ({co1, s1} != exp8) errors = errors + 1;
        if ({co2, s2} != exp8) errors = errors + 1;
      end else begin
        lo = a[3:0] + b[3:0] + cin;
        hi = a[7:4] + b[7:4];
        if ({x1, s1[3:0]} != lo || {co1, s1[7:4]} != hi) errors = errors + 1;
        if ({x2, s2[3:0]} != lo || {co2, s2[7:4]} != hi) errors = errors + 1;
      end
    end
    $display("tb_simd8: 262144 cases checked, errors = %0d", errors);
    $finish;
  end
endmodule
