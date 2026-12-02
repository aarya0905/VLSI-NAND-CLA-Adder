tb_cla4_worst_ab
.include ../tech/TSMC_180nm.txt
.include netlists/cla4.sp
.option method=gear reltol=1e-4
Vdd vdd 0 1.8
Va0 a0 0 PWL(0.0000000e+00 1.800)
Va1 a1 0 PWL(0.0000000e+00 1.800 3.0000000e-09 1.800 3.0500000e-09 0.000)
Va2 a2 0 PWL(0.0000000e+00 1.800)
Va3 a3 0 PWL(0.0000000e+00 0.000)
Vb0 b0 0 PWL(0.0000000e+00 1.800 3.0000000e-09 1.800 3.0500000e-09 0.000)
Vb1 b1 0 PWL(0.0000000e+00 1.800)
Vb2 b2 0 PWL(0.0000000e+00 1.800 3.0000000e-09 1.800 3.0500000e-09 0.000)
Vb3 b3 0 PWL(0.0000000e+00 1.800)
Vc0 c0 0 PWL(0.0000000e+00 0.000 3.0000000e-09 0.000 3.0500000e-09 1.800)
X1 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout vdd 0 cla4
.tran 1p 6n
.meas tran d_s3_last trig at=3.025n targ v(s3) val=0.9 cross=last
.control
run
set curplottitle="GudipatiAarya-2025102077-PartI-Q9-worst-ab"
plot v(a1) v(b0)+2 v(c0)+4 v(s0)+6 v(s1)+8 v(s2)+10 v(s3)+12 xlimit 2.5n 6n
.endc
.end
