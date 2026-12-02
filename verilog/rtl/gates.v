`timescale 1ns/1ps

module inv(input a, output y);
  assign #1 y = ~a;
endmodule

module nand2(input a, input b, output y);
  assign #1 y = ~(a & b);
endmodule

module nand3(input a, input b, input c, output y);
  assign #1 y = ~(a & b & c);
endmodule

module nand4(input a, input b, input c, input d, output y);
  assign #1 y = ~(a & b & c & d);
endmodule
