`timescale 1ns/1ps

module top4(input clk, input [3:0] a, input [3:0] b, input c0, output reg [3:0] s_q, output reg cout_q);
  reg [3:0] a_r, b_r;
  reg c0_r;
  wire [3:0] s;
  wire cout;

  always @(posedge clk) begin
    a_r  <= a;
    b_r  <= b;
    c0_r <= c0;
  end

  cla4_behav adder(a_r, b_r, c0_r, s, cout);

  always @(posedge clk) begin
    s_q    <= s;
    cout_q <= cout;
  end
endmodule
