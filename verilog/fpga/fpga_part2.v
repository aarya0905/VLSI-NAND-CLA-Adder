module fpga_part2(input clk, input [15:0] sw, input [3:0] btn, output [15:0] led);
  reg [7:0] div = 0;
  reg [8:0] count = 0;
  wire slow_clk = div[7];
  reg [7:0] a_r, b_r;
  reg cin_r, simd_r;
  reg [7:0] s_q;
  reg co_q, co0_q;
  wire [7:0] s;
  wire co, co0;
  wire cin1;

  always @(posedge clk) div <= div + 1;
  always @(posedge slow_clk) count <= count + 1;

  always @(posedge slow_clk) begin
    a_r    <= btn[2] ? count[7:0] : sw[7:0];
    b_r    <= sw[15:8];
    cin_r  <= btn[2] ? count[8] : btn[0];
    simd_r <= btn[1];
    s_q    <= s;
    co_q   <= co;
    co0_q  <= co0;
  end

  simd8_behav adder(a_r, b_r, cin_r, simd_r, s, co, co0);
  assign cin1 = co0 & ~simd_r;

  assign led = {2'b0, simd_r, 3'b0, co0_q, co_q, s_q};
endmodule
