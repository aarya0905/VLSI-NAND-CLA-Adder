`timescale 1ns/1ps

module xor_nand(input a, input b, output y, output n1);
  wire n2, n3;
  nand2 x1(a, b, n1);
  nand2 x2(a, n1, n2);
  nand2 x3(b, n1, n3);
  nand2 x4(n2, n3, y);
endmodule

module cla4_nand(input [3:0] a, input [3:0] b, input c0, output [3:0] s, output cout);
  wire [3:0] p;
  wire [3:0] gb;
  wire [2:0] g;
  wire c1, c2, c3;
  wire t10, t21, t20, t32, t31, t30, t43, t42, t41, G, Gb, Pb, P, t40;
  wire u0, u1, u2, u3;

  xor_nand pg0(a[0], b[0], p[0], gb[0]);
  xor_nand pg1(a[1], b[1], p[1], gb[1]);
  xor_nand pg2(a[2], b[2], p[2], gb[2]);
  xor_nand pg3(a[3], b[3], p[3], gb[3]);
  inv i0(gb[0], g[0]);
  inv i1(gb[1], g[1]);
  inv i2(gb[2], g[2]);

  nand2 n1(p[0], c0, t10);
  nand2 n2(t10, gb[0], c1);

  nand2 n3(p[1], g[0], t21);
  nand3 n4(p[1], p[0], c0, t20);
  nand3 n5(t20, t21, gb[1], c2);

  nand2 n6(p[2], g[1], t32);
  nand3 n7(p[2], p[1], g[0], t31);
  nand4 n8(p[2], p[1], p[0], c0, t30);
  nand4 n9(t30, t31, t32, gb[2], c3);

  nand2 n10(p[3], g[2], t43);
  nand3 n11(p[3], p[2], g[1], t42);
  nand4 n12(p[3], p[2], p[1], g[0], t41);
  nand4 n13(t41, t42, t43, gb[3], G);
  inv   n14(G, Gb);
  nand4 n15(p[3], p[2], p[1], p[0], Pb);
  inv   n16(Pb, P);
  nand2 n17(P, c0, t40);
  nand2 n18(t40, Gb, cout);

  xor_nand s0x(p[0], c0, s[0], u0);
  xor_nand s1x(p[1], c1, s[1], u1);
  xor_nand s2x(p[2], c2, s[2], u2);
  xor_nand s3x(p[3], c3, s[3], u3);
endmodule
