`timescale 1ns/1ps

module tb_cla4;
  reg [3:0] a, b;
  reg c0;
  wire [3:0] s1, s2;
  wire co1, co2;
  integer i, errors;

  cla4_behav dut1(a, b, c0, s1, co1);
  cla4_nand  dut2(a, b, c0, s2, co2);

  initial begin
    $dumpfile("tb_cla4.vcd");
    $dumpvars(0, tb_cla4);
    errors = 0;

    a = 4'b0000; b = 4'b0000; c0 = 0; #20;
    a = 4'b1111; b = 4'b0000; c0 = 0; #20;
    a = 4'b1111; b = 4'b0000; c0 = 1; #20;
    a = 4'b1111; b = 4'b1111; c0 = 0; #20;
    a = 4'b0101; b = 4'b1010; c0 = 1; #20;
    a = 4'b0111; b = 4'b0001; c0 = 0; #20;

    for (i = 0; i < 512; i = i + 1) begin
      a  = i[3:0];
      b  = i[7:4];
      c0 = i[8];
      #20;
      if ({co1, s1} != a + b + c0) errors = errors + 1;
      if ({co2, s2} != a + b + c0) errors = errors + 1;
    end

    $display("tb_cla4: 512 cases checked, errors = %0d", errors);
    $finish;
  end
endmodule
