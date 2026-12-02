.subckt INV A Y VDD GND
MP0 Y A VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MN1 Y A GND GND CMOSN W=0.540u L=0.18u AD=0.2430p AS=0.2430p PD=1.980u PS=1.980u
.ends INV
.subckt INVL A Y VDD GND
MP0 Y A VDD VDD CMOSP W=1.800u L=0.18u AD=0.8100p AS=0.8100p PD=4.500u PS=4.500u
MN1 Y A GND GND CMOSN W=0.900u L=0.18u AD=0.4050p AS=0.4050p PD=2.700u PS=2.700u
.ends INVL
.subckt NAND2 A B Y VDD GND
MP0 Y A VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MP1 Y B VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MN2 n1 A Y GND CMOSN W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MN3 GND B n1 GND CMOSN W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
.ends NAND2
.subckt NAND3 A B C Y VDD GND
MP0 Y A VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MP1 Y B VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MP2 Y C VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MN3 n1 A Y GND CMOSN W=1.620u L=0.18u AD=0.7290p AS=0.7290p PD=4.140u PS=4.140u
MN4 n2 B n1 GND CMOSN W=1.620u L=0.18u AD=0.7290p AS=0.7290p PD=4.140u PS=4.140u
MN5 GND C n2 GND CMOSN W=1.620u L=0.18u AD=0.7290p AS=0.7290p PD=4.140u PS=4.140u
.ends NAND3
.subckt NAND4 A B C D Y VDD GND
MP0 Y A VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MP1 Y B VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MP2 Y C VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MP3 Y D VDD VDD CMOSP W=1.080u L=0.18u AD=0.4860p AS=0.4860p PD=3.060u PS=3.060u
MN4 n1 A Y GND CMOSN W=2.160u L=0.18u AD=0.9720p AS=0.9720p PD=5.220u PS=5.220u
MN5 n2 B n1 GND CMOSN W=2.160u L=0.18u AD=0.9720p AS=0.9720p PD=5.220u PS=5.220u
MN6 n3 C n2 GND CMOSN W=2.160u L=0.18u AD=0.9720p AS=0.9720p PD=5.220u PS=5.220u
MN7 GND D n3 GND CMOSN W=2.160u L=0.18u AD=0.9720p AS=0.9720p PD=5.220u PS=5.220u
.ends NAND4
.subckt top4 a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0_q s1_q s2_q s3_q cout_q VDD GND
Xfi_a0_g1 fi_a0_x4 fi_a0_x2 fi_a0_x1 VDD GND NAND2
Xfi_a0_g2 fi_a0_x1 clk fi_a0_x2 VDD GND NAND2
Xfi_a0_g3 fi_a0_x2 clk fi_a0_x4 fi_a0_x3 VDD GND NAND3
Xfi_a0_g4 fi_a0_x3 a0 fi_a0_x4 VDD GND NAND2
Xfi_a0_g5 fi_a0_x2 fi_a0_qb a0_r VDD GND NAND2
Xfi_a0_g6 a0_r fi_a0_x3 fi_a0_qb VDD GND NAND2
Xfi_a1_g1 fi_a1_x4 fi_a1_x2 fi_a1_x1 VDD GND NAND2
Xfi_a1_g2 fi_a1_x1 clk fi_a1_x2 VDD GND NAND2
Xfi_a1_g3 fi_a1_x2 clk fi_a1_x4 fi_a1_x3 VDD GND NAND3
Xfi_a1_g4 fi_a1_x3 a1 fi_a1_x4 VDD GND NAND2
Xfi_a1_g5 fi_a1_x2 fi_a1_qb a1_r VDD GND NAND2
Xfi_a1_g6 a1_r fi_a1_x3 fi_a1_qb VDD GND NAND2
Xfi_a2_g1 fi_a2_x4 fi_a2_x2 fi_a2_x1 VDD GND NAND2
Xfi_a2_g2 fi_a2_x1 clk fi_a2_x2 VDD GND NAND2
Xfi_a2_g3 fi_a2_x2 clk fi_a2_x4 fi_a2_x3 VDD GND NAND3
Xfi_a2_g4 fi_a2_x3 a2 fi_a2_x4 VDD GND NAND2
Xfi_a2_g5 fi_a2_x2 fi_a2_qb a2_r VDD GND NAND2
Xfi_a2_g6 a2_r fi_a2_x3 fi_a2_qb VDD GND NAND2
Xfi_a3_g1 fi_a3_x4 fi_a3_x2 fi_a3_x1 VDD GND NAND2
Xfi_a3_g2 fi_a3_x1 clk fi_a3_x2 VDD GND NAND2
Xfi_a3_g3 fi_a3_x2 clk fi_a3_x4 fi_a3_x3 VDD GND NAND3
Xfi_a3_g4 fi_a3_x3 a3 fi_a3_x4 VDD GND NAND2
Xfi_a3_g5 fi_a3_x2 fi_a3_qb a3_r VDD GND NAND2
Xfi_a3_g6 a3_r fi_a3_x3 fi_a3_qb VDD GND NAND2
Xfi_b0_g1 fi_b0_x4 fi_b0_x2 fi_b0_x1 VDD GND NAND2
Xfi_b0_g2 fi_b0_x1 clk fi_b0_x2 VDD GND NAND2
Xfi_b0_g3 fi_b0_x2 clk fi_b0_x4 fi_b0_x3 VDD GND NAND3
Xfi_b0_g4 fi_b0_x3 b0 fi_b0_x4 VDD GND NAND2
Xfi_b0_g5 fi_b0_x2 fi_b0_qb b0_r VDD GND NAND2
Xfi_b0_g6 b0_r fi_b0_x3 fi_b0_qb VDD GND NAND2
Xfi_b1_g1 fi_b1_x4 fi_b1_x2 fi_b1_x1 VDD GND NAND2
Xfi_b1_g2 fi_b1_x1 clk fi_b1_x2 VDD GND NAND2
Xfi_b1_g3 fi_b1_x2 clk fi_b1_x4 fi_b1_x3 VDD GND NAND3
Xfi_b1_g4 fi_b1_x3 b1 fi_b1_x4 VDD GND NAND2
Xfi_b1_g5 fi_b1_x2 fi_b1_qb b1_r VDD GND NAND2
Xfi_b1_g6 b1_r fi_b1_x3 fi_b1_qb VDD GND NAND2
Xfi_b2_g1 fi_b2_x4 fi_b2_x2 fi_b2_x1 VDD GND NAND2
Xfi_b2_g2 fi_b2_x1 clk fi_b2_x2 VDD GND NAND2
Xfi_b2_g3 fi_b2_x2 clk fi_b2_x4 fi_b2_x3 VDD GND NAND3
Xfi_b2_g4 fi_b2_x3 b2 fi_b2_x4 VDD GND NAND2
Xfi_b2_g5 fi_b2_x2 fi_b2_qb b2_r VDD GND NAND2
Xfi_b2_g6 b2_r fi_b2_x3 fi_b2_qb VDD GND NAND2
Xfi_b3_g1 fi_b3_x4 fi_b3_x2 fi_b3_x1 VDD GND NAND2
Xfi_b3_g2 fi_b3_x1 clk fi_b3_x2 VDD GND NAND2
Xfi_b3_g3 fi_b3_x2 clk fi_b3_x4 fi_b3_x3 VDD GND NAND3
Xfi_b3_g4 fi_b3_x3 b3 fi_b3_x4 VDD GND NAND2
Xfi_b3_g5 fi_b3_x2 fi_b3_qb b3_r VDD GND NAND2
Xfi_b3_g6 b3_r fi_b3_x3 fi_b3_qb VDD GND NAND2
Xfi_c0_g1 fi_c0_x4 fi_c0_x2 fi_c0_x1 VDD GND NAND2
Xfi_c0_g2 fi_c0_x1 clk fi_c0_x2 VDD GND NAND2
Xfi_c0_g3 fi_c0_x2 clk fi_c0_x4 fi_c0_x3 VDD GND NAND3
Xfi_c0_g4 fi_c0_x3 c0 fi_c0_x4 VDD GND NAND2
Xfi_c0_g5 fi_c0_x2 fi_c0_qb c0_r VDD GND NAND2
Xfi_c0_g6 c0_r fi_c0_x3 fi_c0_qb VDD GND NAND2
Xpg0_x1 a0_r b0_r gb0 VDD GND NAND2
Xpg0_x2 a0_r gb0 pg0_n2 VDD GND NAND2
Xpg0_x3 b0_r gb0 pg0_n3 VDD GND NAND2
Xpg0_x4 pg0_n2 pg0_n3 p0 VDD GND NAND2
Xpg0_g gb0 g0 VDD GND INV
Xsm0_x1 p0 c0_r sm0_n1 VDD GND NAND2
Xsm0_x2 p0 sm0_n1 sm0_n2 VDD GND NAND2
Xsm0_x3 c0_r sm0_n1 sm0_n3 VDD GND NAND2
Xsm0_x4 sm0_n2 sm0_n3 s0 VDD GND NAND2
Xpg1_x1 a1_r b1_r gb1 VDD GND NAND2
Xpg1_x2 a1_r gb1 pg1_n2 VDD GND NAND2
Xpg1_x3 b1_r gb1 pg1_n3 VDD GND NAND2
Xpg1_x4 pg1_n2 pg1_n3 p1 VDD GND NAND2
Xpg1_g gb1 g1 VDD GND INV
Xsm1_x1 p1 c1 sm1_n1 VDD GND NAND2
Xsm1_x2 p1 sm1_n1 sm1_n2 VDD GND NAND2
Xsm1_x3 c1 sm1_n1 sm1_n3 VDD GND NAND2
Xsm1_x4 sm1_n2 sm1_n3 s1 VDD GND NAND2
Xcl_t10 p0 c0_r t10 VDD GND NAND2
Xcl_c1 t10 gb0 c1 VDD GND NAND2
Xcl_t21 p1 g0 t21 VDD GND NAND2
Xcl_t20 p1 p0 c0_r t20 VDD GND NAND3
Xcl_c2 t20 t21 gb1 c2 VDD GND NAND3
Xcl_t32 p2 g1 t32 VDD GND NAND2
Xcl_t31 p2 p1 g0 t31 VDD GND NAND3
Xcl_t30 p2 p1 p0 c0_r t30 VDD GND NAND4
Xcl_c3 t30 t31 t32 gb2 c3 VDD GND NAND4
Xcl_t43 p3 g2 t43 VDD GND NAND2
Xcl_t42 p3 p2 g1 t42 VDD GND NAND3
Xcl_t41 p3 p2 p1 g0 t41 VDD GND NAND4
Xcl_G t41 t42 t43 gb3 G VDD GND NAND4
Xcl_Gb G Gb VDD GND INV
Xcl_Pb p3 p2 p1 p0 Pb VDD GND NAND4
Xcl_P Pb P VDD GND INV
Xcl_t40 P c0_r t40 VDD GND NAND2
Xcl_c4 t40 Gb cout VDD GND NAND2
Xpg2_x1 a2_r b2_r gb2 VDD GND NAND2
Xpg2_x2 a2_r gb2 pg2_n2 VDD GND NAND2
Xpg2_x3 b2_r gb2 pg2_n3 VDD GND NAND2
Xpg2_x4 pg2_n2 pg2_n3 p2 VDD GND NAND2
Xpg2_g gb2 g2 VDD GND INV
Xsm2_x1 p2 c2 sm2_n1 VDD GND NAND2
Xsm2_x2 p2 sm2_n1 sm2_n2 VDD GND NAND2
Xsm2_x3 c2 sm2_n1 sm2_n3 VDD GND NAND2
Xsm2_x4 sm2_n2 sm2_n3 s2 VDD GND NAND2
Xpg3_x1 a3_r b3_r gb3 VDD GND NAND2
Xpg3_x2 a3_r gb3 pg3_n2 VDD GND NAND2
Xpg3_x3 b3_r gb3 pg3_n3 VDD GND NAND2
Xpg3_x4 pg3_n2 pg3_n3 p3 VDD GND NAND2
Xsm3_x1 p3 c3 sm3_n1 VDD GND NAND2
Xsm3_x2 p3 sm3_n1 sm3_n2 VDD GND NAND2
Xsm3_x3 c3 sm3_n1 sm3_n3 VDD GND NAND2
Xsm3_x4 sm3_n2 sm3_n3 s3 VDD GND NAND2
Xfo_s0_g1 fo_s0_x4 fo_s0_x2 fo_s0_x1 VDD GND NAND2
Xfo_s0_g2 fo_s0_x1 clk fo_s0_x2 VDD GND NAND2
Xfo_s0_g3 fo_s0_x2 clk fo_s0_x4 fo_s0_x3 VDD GND NAND3
Xfo_s0_g4 fo_s0_x3 s0 fo_s0_x4 VDD GND NAND2
Xfo_s0_g5 fo_s0_x2 fo_s0_qb s0_q VDD GND NAND2
Xld_s0_q s0_q s0_q_ld VDD GND INVL
Xfo_s0_g6 s0_q fo_s0_x3 fo_s0_qb VDD GND NAND2
Xfo_s1_g1 fo_s1_x4 fo_s1_x2 fo_s1_x1 VDD GND NAND2
Xfo_s1_g2 fo_s1_x1 clk fo_s1_x2 VDD GND NAND2
Xfo_s1_g3 fo_s1_x2 clk fo_s1_x4 fo_s1_x3 VDD GND NAND3
Xfo_s1_g4 fo_s1_x3 s1 fo_s1_x4 VDD GND NAND2
Xfo_s1_g5 fo_s1_x2 fo_s1_qb s1_q VDD GND NAND2
Xld_s1_q s1_q s1_q_ld VDD GND INVL
Xfo_s1_g6 s1_q fo_s1_x3 fo_s1_qb VDD GND NAND2
Xfo_s2_g1 fo_s2_x4 fo_s2_x2 fo_s2_x1 VDD GND NAND2
Xfo_s2_g2 fo_s2_x1 clk fo_s2_x2 VDD GND NAND2
Xfo_s2_g3 fo_s2_x2 clk fo_s2_x4 fo_s2_x3 VDD GND NAND3
Xfo_s2_g4 fo_s2_x3 s2 fo_s2_x4 VDD GND NAND2
Xfo_s2_g5 fo_s2_x2 fo_s2_qb s2_q VDD GND NAND2
Xld_s2_q s2_q s2_q_ld VDD GND INVL
Xfo_s2_g6 s2_q fo_s2_x3 fo_s2_qb VDD GND NAND2
Xfo_s3_g1 fo_s3_x4 fo_s3_x2 fo_s3_x1 VDD GND NAND2
Xfo_s3_g2 fo_s3_x1 clk fo_s3_x2 VDD GND NAND2
Xfo_s3_g3 fo_s3_x2 clk fo_s3_x4 fo_s3_x3 VDD GND NAND3
Xfo_s3_g4 fo_s3_x3 s3 fo_s3_x4 VDD GND NAND2
Xfo_s3_g5 fo_s3_x2 fo_s3_qb s3_q VDD GND NAND2
Xld_s3_q s3_q s3_q_ld VDD GND INVL
Xfo_s3_g6 s3_q fo_s3_x3 fo_s3_qb VDD GND NAND2
Xfo_cout_g1 fo_cout_x4 fo_cout_x2 fo_cout_x1 VDD GND NAND2
Xfo_cout_g2 fo_cout_x1 clk fo_cout_x2 VDD GND NAND2
Xfo_cout_g3 fo_cout_x2 clk fo_cout_x4 fo_cout_x3 VDD GND NAND3
Xfo_cout_g4 fo_cout_x3 cout fo_cout_x4 VDD GND NAND2
Xfo_cout_g5 fo_cout_x2 fo_cout_qb cout_q VDD GND NAND2
Xld_cout_q cout_q cout_q_ld VDD GND INVL
Xfo_cout_g6 cout_q fo_cout_x3 fo_cout_qb VDD GND NAND2
.ends top4
