`timescale 1ns/1ps

module tb_dff;
  reg d, clk;
  wire q1, qb1, q2;
  integer k, errors;

  dff_nand dut1(d, clk, q1, qb1);
  dff_beh  dut2(clk, d, q2);

  always #10 clk = ~clk;

  initial begin
    $dumpfile("tb_dff.vcd");
    $dumpvars(0, tb_dff);
    clk = 0; d = 0; errors = 0;
    #25;
    for (k = 0; k < 100; k = k + 1) begin
      @(negedge clk) d = $random;
      @(posedge clk) #5;
      if (q1 != q2) errors = errors + 1;
    end
    $display("tb_dff: 100 clock edges checked, errors = %0d", errors);
    $finish;
  end
endmodule
