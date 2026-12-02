tb_simd_delay
.include ../tech/TSMC_180nm.txt
.include netlists/cla8_simd.sp
.option method=gear reltol=1e-4
Vdd vdd 0 1.8
.param MODE=0
Vsimd simd 0 'MODE*1.8'
Va0 a0 0 PWL(0.0000000e+00 1.800)
Va1 a1 0 PWL(0.0000000e+00 1.800)
Va2 a2 0 PWL(0.0000000e+00 1.800)
Va3 a3 0 PWL(0.0000000e+00 1.800)
Va4 a4 0 PWL(0.0000000e+00 1.800)
Va5 a5 0 PWL(0.0000000e+00 1.800)
Va6 a6 0 PWL(0.0000000e+00 1.800)
Va7 a7 0 PWL(0.0000000e+00 1.800)
Vb0 b0 0 PWL(0.0000000e+00 0.000)
Vb1 b1 0 PWL(0.0000000e+00 0.000)
Vb2 b2 0 PWL(0.0000000e+00 0.000)
Vb3 b3 0 PWL(0.0000000e+00 0.000)
Vb4 b4 0 PWL(0.0000000e+00 0.000)
Vb5 b5 0 PWL(0.0000000e+00 0.000)
Vb6 b6 0 PWL(0.0000000e+00 0.000)
Vb7 b7 0 PWL(0.0000000e+00 0.000)
Vcin cin 0 PWL(0.0000000e+00 0.000 4.0000000e-09 0.000 4.0500000e-09 1.800 8.0000000e-09 1.800 8.0500000e-09 0.000 1.2000000e-08 0.000 1.2050000e-08 1.800)
X1 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin simd s0 s1 s2 s3 s4 s5 s6 s7 cout cout0 cin1 vdd 0 cla8_simd
.tran 1p 16n
.meas tran tpd_s7_r trig v(cin) val=0.9 rise=1 targ v(s7) val=0.9 cross=1 td=3.6n
.meas tran tpd_s7_f trig v(cin) val=0.9 fall=1 targ v(s7) val=0.9 cross=1 td=7.6n
.meas tran tpd_s3_f trig v(cin) val=0.9 fall=1 targ v(s3) val=0.9 cross=1 td=7.6n
.control
run
set curplottitle="GudipatiAarya-2025102077-PartII-Q3-simd-delay"
plot v(cin) v(cin1)+2 v(s3)+4 v(s7)+6 v(cout0)+8 v(cout)+10
.endc
.end
