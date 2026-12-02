module fpga_part2(input clk, input [15:0] sw, input btnL, input btnR, input btnU, output [15:0] led, output [7:0] ja);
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
    a_r    <= btnU ? count[7:0] : sw[7:0];
    b_r    <= sw[15:8];
    cin_r  <= btnU ? count[8] : btnL;
    simd_r <= btnR;
    s_q    <= s;
    co_q   <= co;
    co0_q  <= co0;
  end

  simd8_behav adder(a_r, b_r, cin_r, simd_r, s, co, co0);
  assign cin1 = co0 & ~simd_r;

  assign led = {2'b0, simd_r, 3'b0, co0_q, co_q, s_q};
  assign ja  = {co_q, s_q[7], s_q[3], cin1, co0, cin_r, simd_r, slow_clk};
endmodule
