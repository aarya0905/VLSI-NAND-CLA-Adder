module fpga_part1(input clk, input [15:0] sw, output [15:0] led, output [7:0] ja);
  reg [7:0] div = 0;
  reg [8:0] count = 0;
  wire slow_clk = div[7];
  wire [8:0] in;
  wire [3:0] s;
  wire co;

  always @(posedge clk) div <= div + 1;
  always @(posedge slow_clk) count <= count + 1;

  assign in = sw[15] ? count : sw[8:0];

  top4 adder(slow_clk, in[3:0], in[7:4], in[8], s, co);

  assign led = {11'b0, co, s};
  assign ja  = {1'b0, co, s, in[8], slow_clk};
endmodule
