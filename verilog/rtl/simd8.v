`timescale 1ns/1ps

module gating_nand(input cout0, input simd, output cin1);
  wire simdb, t;
  inv   i0(simd, simdb);
  nand2 n0(cout0, simdb, t);
  inv   i1(t, cin1);
endmodule

module simd8_nand(input [7:0] a, input [7:0] b, input cin, input simd, output [7:0] s, output cout, output cout0);
  wire cin1;
  cla4_nand   lower(a[3:0], b[3:0], cin, s[3:0], cout0);
  gating_nand gate (cout0, simd, cin1);
  cla4_nand   upper(a[7:4], b[7:4], cin1, s[7:4], cout);
endmodule

module simd8_behav(input [7:0] a, input [7:0] b, input cin, input simd, output [7:0] s, output cout, output cout0);
  wire cin1;
  cla4_behav lower(a[3:0], b[3:0], cin, s[3:0], cout0);
  assign cin1 = cout0 & ~simd;
  cla4_behav upper(a[7:4], b[7:4], cin1, s[7:4], cout);
endmodule
