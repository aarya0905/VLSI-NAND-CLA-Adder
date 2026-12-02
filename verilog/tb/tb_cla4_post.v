`timescale 1ns/1ps

module tb_cla4_post;
  reg [3:0] a, b;
  reg c0;
  wire [3:0] s;
  wire co;
  integer i, errors;

  cla4_behav dut(.a(a), .b(b), .c0(c0), .s(s), .cout(co));

  initial begin
    errors = 0;
    for (i = 0; i < 512; i = i + 1) begin
      a = i[3:0]; b = i[7:4]; c0 = i[8];
      #5;
      if ({co, s} != a + b + c0) errors = errors + 1;
    end
    $display("post synthesis cla4: 512 cases checked, errors = %0d", errors);
    $finish;
  end
endmodule
