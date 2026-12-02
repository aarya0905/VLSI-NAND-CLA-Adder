tb_cla4_critical
.include ../tech/TSMC_180nm.txt
.include netlists/cla4.sp
.option method=gear reltol=1e-4
Vdd vdd 0 1.8
Va0 a0 0 PWL(0.0000000e+00 1.800)
Va1 a1 0 PWL(0.0000000e+00 1.800)
Va2 a2 0 PWL(0.0000000e+00 1.800)
Va3 a3 0 PWL(0.0000000e+00 1.800)
Vb0 b0 0 PWL(0.0000000e+00 0.000)
Vb1 b1 0 PWL(0.0000000e+00 0.000)
Vb2 b2 0 PWL(0.0000000e+00 0.000)
Vb3 b3 0 PWL(0.0000000e+00 0.000)
Vc0 c0 0 PWL(0.0000000e+00 0.000 3.0000000e-09 0.000 3.0500000e-09 1.800 6.0000000e-09 1.800 6.0500000e-09 0.000 9.0000000e-09 0.000 9.0500000e-09 1.800)
X1 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout vdd 0 cla4
.tran 1p 12n
.meas tran d_s0_r trig v(c0) val=0.9 rise=1 targ v(s0) val=0.9 cross=1 td=2.7n
.meas tran d_s0_f trig v(c0) val=0.9 fall=1 targ v(s0) val=0.9 cross=1 td=5.7n
.meas tran d_s1_r trig v(c0) val=0.9 rise=1 targ v(s1) val=0.9 cross=1 td=2.7n
.meas tran d_s1_f trig v(c0) val=0.9 fall=1 targ v(s1) val=0.9 cross=1 td=5.7n
.meas tran d_s2_r trig v(c0) val=0.9 rise=1 targ v(s2) val=0.9 cross=1 td=2.7n
.meas tran d_s2_f trig v(c0) val=0.9 fall=1 targ v(s2) val=0.9 cross=1 td=5.7n
.meas tran d_s3_r trig v(c0) val=0.9 rise=1 targ v(s3) val=0.9 cross=1 td=2.7n
.meas tran d_s3_f trig v(c0) val=0.9 fall=1 targ v(s3) val=0.9 cross=1 td=5.7n
.meas tran d_cout_r trig v(c0) val=0.9 rise=1 targ v(cout) val=0.9 cross=1 td=2.7n
.meas tran d_cout_f trig v(c0) val=0.9 fall=1 targ v(cout) val=0.9 cross=1 td=5.7n
.meas tran iavg avg i(Vdd) from=3n to=9n
.control
run
set curplottitle="GudipatiAarya-2025102077-PartI-Q9-critical"
plot v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(cout)+10
.endc
.end
