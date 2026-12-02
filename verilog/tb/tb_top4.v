`timescale 1ns/1ps

module tb_top4;
  reg clk;
  reg [3:0] a, b;
  reg c0;
  wire [3:0] s;
  wire co;
  reg [4:0] expected [0:600];
  integer i, errors;

  top4 dut(clk, a, b, c0, s, co);

  always #5 clk = ~clk;

  initial begin
    $dumpfile("tb_top4.vcd");
    $dumpvars(0, tb_top4);
    clk = 0; a = 0; b = 0; c0 = 0; errors = 0;
    for (i = 0; i < 514; i = i + 1) begin
      @(negedge clk);
      a  = i[3:0];
      b  = i[7:4];
      c0 = i[8];
      expected[i] = a + b + c0;
      if (i >= 2)
        if ({co, s} != expected[i-2]) errors = errors + 1;
    end
    $display("tb_top4: 512 clocked cases checked, errors = %0d", errors);
    $finish;
  end
endmodule
