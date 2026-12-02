`timescale 1ns/1ps

module dff_nand(input d, input clk, output q, output qb);
  wire x1, x2, x3, x4;
  nand2 g1(x4, x2, x1);
  nand2 g2(x1, clk, x2);
  nand3 g3(x2, clk, x4, x3);
  nand2 g4(x3, d, x4);
  nand2 g5(x2, qb, q);
  nand2 g6(q, x3, qb);
endmodule

module dff_beh(input clk, input d, output reg q);
  always @(posedge clk)
    q <= d;
endmodule
