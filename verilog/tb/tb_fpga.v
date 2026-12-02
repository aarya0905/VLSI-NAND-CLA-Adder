`timescale 1ns/1ps

module tb_fpga;
  reg clk;
  reg [15:0] sw1, sw2;
  reg btnL, btnR, btnU;
  wire [15:0] led1, led2;
  wire [7:0] ja1, ja2;
  integer errors, i;
  reg [4:0] e4;
  reg [8:0] e8;

  fpga_part1 p1(clk, sw1, led1, ja1);
  fpga_part2 p2(clk, sw2, btnL, btnR, btnU, led2, ja2);

  always #5 clk = ~clk;

  initial begin
    clk = 0; errors = 0; btnL = 0; btnR = 0; btnU = 0;
    for (i = 0; i < 60; i = i + 1) begin
      sw1 = {7'b0, $random} & 16'h01FF;
      sw2 = $random;
      btnL = $random; btnR = $random;
      #20000;
      e4 = sw1[3:0] + sw1[7:4] + sw1[8];
      if (led1[4:0] != e4) errors = errors + 1;
      if (btnR == 0) begin
        e8 = sw2[7:0] + sw2[15:8] + btnL;
        if ({led2[8], led2[7:0]} != e8) errors = errors + 1;
      end else begin
        if ({led2[9], led2[3:0]} != sw2[3:0] + sw2[11:8] + btnL) errors = errors + 1;
        if ({led2[8], led2[7:4]} != sw2[7:4] + sw2[15:12]) errors = errors + 1;
      end
      if (led2[13] != btnR) errors = errors + 1;
    end
    $display("tb_fpga: 60 switch settings on both boards, errors = %0d", errors);
    $finish;
  end
endmodule
