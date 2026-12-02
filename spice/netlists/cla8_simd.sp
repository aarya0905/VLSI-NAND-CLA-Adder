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
.subckt cla8_simd a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin simd s0 s1 s2 s3 s4 s5 s6 s7 cout cout0 cin1 VDD GND
Xu0_pg0_x1 a0 b0 u0_gb0 VDD GND NAND2
Xu0_pg0_x2 a0 u0_gb0 u0_pg0_n2 VDD GND NAND2
Xu0_pg0_x3 b0 u0_gb0 u0_pg0_n3 VDD GND NAND2
Xu0_pg0_x4 u0_pg0_n2 u0_pg0_n3 u0_p0 VDD GND NAND2
Xu0_pg0_g u0_gb0 u0_g0 VDD GND INV
Xu0_sm0_x1 u0_p0 cin u0_sm0_n1 VDD GND NAND2
Xu0_sm0_x2 u0_p0 u0_sm0_n1 u0_sm0_n2 VDD GND NAND2
Xu0_sm0_x3 cin u0_sm0_n1 u0_sm0_n3 VDD GND NAND2
Xu0_sm0_x4 u0_sm0_n2 u0_sm0_n3 s0 VDD GND NAND2
Xld_s0 s0 s0_ld VDD GND INVL
Xu0_pg1_x1 a1 b1 u0_gb1 VDD GND NAND2
Xu0_pg1_x2 a1 u0_gb1 u0_pg1_n2 VDD GND NAND2
Xu0_pg1_x3 b1 u0_gb1 u0_pg1_n3 VDD GND NAND2
Xu0_pg1_x4 u0_pg1_n2 u0_pg1_n3 u0_p1 VDD GND NAND2
Xu0_pg1_g u0_gb1 u0_g1 VDD GND INV
Xu0_sm1_x1 u0_p1 u0_c1 u0_sm1_n1 VDD GND NAND2
Xu0_sm1_x2 u0_p1 u0_sm1_n1 u0_sm1_n2 VDD GND NAND2
Xu0_sm1_x3 u0_c1 u0_sm1_n1 u0_sm1_n3 VDD GND NAND2
Xu0_sm1_x4 u0_sm1_n2 u0_sm1_n3 s1 VDD GND NAND2
Xld_s1 s1 s1_ld VDD GND INVL
Xu0_cl_t10 u0_p0 cin u0_t10 VDD GND NAND2
Xu0_cl_c1 u0_t10 u0_gb0 u0_c1 VDD GND NAND2
Xu0_cl_t21 u0_p1 u0_g0 u0_t21 VDD GND NAND2
Xu0_cl_t20 u0_p1 u0_p0 cin u0_t20 VDD GND NAND3
Xu0_cl_c2 u0_t20 u0_t21 u0_gb1 u0_c2 VDD GND NAND3
Xu0_cl_t32 u0_p2 u0_g1 u0_t32 VDD GND NAND2
Xu0_cl_t31 u0_p2 u0_p1 u0_g0 u0_t31 VDD GND NAND3
Xu0_cl_t30 u0_p2 u0_p1 u0_p0 cin u0_t30 VDD GND NAND4
Xu0_cl_c3 u0_t30 u0_t31 u0_t32 u0_gb2 u0_c3 VDD GND NAND4
Xu0_cl_t43 u0_p3 u0_g2 u0_t43 VDD GND NAND2
Xu0_cl_t42 u0_p3 u0_p2 u0_g1 u0_t42 VDD GND NAND3
Xu0_cl_t41 u0_p3 u0_p2 u0_p1 u0_g0 u0_t41 VDD GND NAND4
Xu0_cl_G u0_t41 u0_t42 u0_t43 u0_gb3 u0_G VDD GND NAND4
Xu0_cl_Gb u0_G u0_Gb VDD GND INV
Xu0_cl_Pb u0_p3 u0_p2 u0_p1 u0_p0 u0_Pb VDD GND NAND4
Xu0_cl_P u0_Pb u0_P VDD GND INV
Xu0_cl_t40 u0_P cin u0_t40 VDD GND NAND2
Xu0_cl_c4 u0_t40 u0_Gb cout0 VDD GND NAND2
Xu0_pg2_x1 a2 b2 u0_gb2 VDD GND NAND2
Xu0_pg2_x2 a2 u0_gb2 u0_pg2_n2 VDD GND NAND2
Xu0_pg2_x3 b2 u0_gb2 u0_pg2_n3 VDD GND NAND2
Xu0_pg2_x4 u0_pg2_n2 u0_pg2_n3 u0_p2 VDD GND NAND2
Xu0_pg2_g u0_gb2 u0_g2 VDD GND INV
Xu0_sm2_x1 u0_p2 u0_c2 u0_sm2_n1 VDD GND NAND2
Xu0_sm2_x2 u0_p2 u0_sm2_n1 u0_sm2_n2 VDD GND NAND2
Xu0_sm2_x3 u0_c2 u0_sm2_n1 u0_sm2_n3 VDD GND NAND2
Xu0_sm2_x4 u0_sm2_n2 u0_sm2_n3 s2 VDD GND NAND2
Xld_s2 s2 s2_ld VDD GND INVL
Xu0_pg3_x1 a3 b3 u0_gb3 VDD GND NAND2
Xu0_pg3_x2 a3 u0_gb3 u0_pg3_n2 VDD GND NAND2
Xu0_pg3_x3 b3 u0_gb3 u0_pg3_n3 VDD GND NAND2
Xu0_pg3_x4 u0_pg3_n2 u0_pg3_n3 u0_p3 VDD GND NAND2
Xu0_sm3_x1 u0_p3 u0_c3 u0_sm3_n1 VDD GND NAND2
Xu0_sm3_x2 u0_p3 u0_sm3_n1 u0_sm3_n2 VDD GND NAND2
Xu0_sm3_x3 u0_c3 u0_sm3_n1 u0_sm3_n3 VDD GND NAND2
Xu0_sm3_x4 u0_sm3_n2 u0_sm3_n3 s3 VDD GND NAND2
Xld_s3 s3 s3_ld VDD GND INVL
Xgt_ms simd simdb VDD GND INV
Xgt_nd cout0 simdb cin1b VDD GND NAND2
Xgt_o cin1b cin1 VDD GND INV
Xu1_pg0_x1 a4 b4 u1_gb0 VDD GND NAND2
Xu1_pg0_x2 a4 u1_gb0 u1_pg0_n2 VDD GND NAND2
Xu1_pg0_x3 b4 u1_gb0 u1_pg0_n3 VDD GND NAND2
Xu1_pg0_x4 u1_pg0_n2 u1_pg0_n3 u1_p0 VDD GND NAND2
Xu1_pg0_g u1_gb0 u1_g0 VDD GND INV
Xu1_sm0_x1 u1_p0 cin1 u1_sm0_n1 VDD GND NAND2
Xu1_sm0_x2 u1_p0 u1_sm0_n1 u1_sm0_n2 VDD GND NAND2
Xu1_sm0_x3 cin1 u1_sm0_n1 u1_sm0_n3 VDD GND NAND2
Xu1_sm0_x4 u1_sm0_n2 u1_sm0_n3 s4 VDD GND NAND2
Xld_s4 s4 s4_ld VDD GND INVL
Xu1_pg1_x1 a5 b5 u1_gb1 VDD GND NAND2
Xu1_pg1_x2 a5 u1_gb1 u1_pg1_n2 VDD GND NAND2
Xu1_pg1_x3 b5 u1_gb1 u1_pg1_n3 VDD GND NAND2
Xu1_pg1_x4 u1_pg1_n2 u1_pg1_n3 u1_p1 VDD GND NAND2
Xu1_pg1_g u1_gb1 u1_g1 VDD GND INV
Xu1_sm1_x1 u1_p1 u1_c1 u1_sm1_n1 VDD GND NAND2
Xu1_sm1_x2 u1_p1 u1_sm1_n1 u1_sm1_n2 VDD GND NAND2
Xu1_sm1_x3 u1_c1 u1_sm1_n1 u1_sm1_n3 VDD GND NAND2
Xu1_sm1_x4 u1_sm1_n2 u1_sm1_n3 s5 VDD GND NAND2
Xld_s5 s5 s5_ld VDD GND INVL
Xu1_cl_t10 u1_p0 cin1 u1_t10 VDD GND NAND2
Xu1_cl_c1 u1_t10 u1_gb0 u1_c1 VDD GND NAND2
Xu1_cl_t21 u1_p1 u1_g0 u1_t21 VDD GND NAND2
Xu1_cl_t20 u1_p1 u1_p0 cin1 u1_t20 VDD GND NAND3
Xu1_cl_c2 u1_t20 u1_t21 u1_gb1 u1_c2 VDD GND NAND3
Xu1_cl_t32 u1_p2 u1_g1 u1_t32 VDD GND NAND2
Xu1_cl_t31 u1_p2 u1_p1 u1_g0 u1_t31 VDD GND NAND3
Xu1_cl_t30 u1_p2 u1_p1 u1_p0 cin1 u1_t30 VDD GND NAND4
Xu1_cl_c3 u1_t30 u1_t31 u1_t32 u1_gb2 u1_c3 VDD GND NAND4
Xu1_cl_t43 u1_p3 u1_g2 u1_t43 VDD GND NAND2
Xu1_cl_t42 u1_p3 u1_p2 u1_g1 u1_t42 VDD GND NAND3
Xu1_cl_t41 u1_p3 u1_p2 u1_p1 u1_g0 u1_t41 VDD GND NAND4
Xu1_cl_G u1_t41 u1_t42 u1_t43 u1_gb3 u1_G VDD GND NAND4
Xu1_cl_Gb u1_G u1_Gb VDD GND INV
Xu1_cl_Pb u1_p3 u1_p2 u1_p1 u1_p0 u1_Pb VDD GND NAND4
Xu1_cl_P u1_Pb u1_P VDD GND INV
Xu1_cl_t40 u1_P cin1 u1_t40 VDD GND NAND2
Xu1_cl_c4 u1_t40 u1_Gb cout VDD GND NAND2
Xld_cout cout cout_ld VDD GND INVL
Xu1_pg2_x1 a6 b6 u1_gb2 VDD GND NAND2
Xu1_pg2_x2 a6 u1_gb2 u1_pg2_n2 VDD GND NAND2
Xu1_pg2_x3 b6 u1_gb2 u1_pg2_n3 VDD GND NAND2
Xu1_pg2_x4 u1_pg2_n2 u1_pg2_n3 u1_p2 VDD GND NAND2
Xu1_pg2_g u1_gb2 u1_g2 VDD GND INV
Xu1_sm2_x1 u1_p2 u1_c2 u1_sm2_n1 VDD GND NAND2
Xu1_sm2_x2 u1_p2 u1_sm2_n1 u1_sm2_n2 VDD GND NAND2
Xu1_sm2_x3 u1_c2 u1_sm2_n1 u1_sm2_n3 VDD GND NAND2
Xu1_sm2_x4 u1_sm2_n2 u1_sm2_n3 s6 VDD GND NAND2
Xld_s6 s6 s6_ld VDD GND INVL
Xu1_pg3_x1 a7 b7 u1_gb3 VDD GND NAND2
Xu1_pg3_x2 a7 u1_gb3 u1_pg3_n2 VDD GND NAND2
Xu1_pg3_x3 b7 u1_gb3 u1_pg3_n3 VDD GND NAND2
Xu1_pg3_x4 u1_pg3_n2 u1_pg3_n3 u1_p3 VDD GND NAND2
Xu1_sm3_x1 u1_p3 u1_c3 u1_sm3_n1 VDD GND NAND2
Xu1_sm3_x2 u1_p3 u1_sm3_n1 u1_sm3_n2 VDD GND NAND2
Xu1_sm3_x3 u1_c3 u1_sm3_n1 u1_sm3_n3 VDD GND NAND2
Xu1_sm3_x4 u1_sm3_n2 u1_sm3_n3 s7 VDD GND NAND2
Xld_s7 s7 s7_ld VDD GND INVL
.ends cla8_simd
