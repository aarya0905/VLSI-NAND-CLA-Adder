tb_dff
.include ../tech/TSMC_180nm.txt
.include netlists/dff.sp
.option method=gear reltol=1e-4
Vdd vdd 0 1.8

.include netlists/INVL.sp
Vclk clk 0 PULSE(0 1.8 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 0 2.4n 0 2.45n 1.8 4.4n 1.8 4.45n 0 6.4n 0 6.45n 1.8 10.4n 1.8 10.45n 0)
X1 d clk q vdd 0 dff
Xload q qload vdd 0 INVL
.tran 1p 14n
.meas tran tcq_rise trig v(clk) val=0.9 rise=2 targ v(q) val=0.9 rise=1 td=2.9n
.meas tran tcq_fall trig v(clk) val=0.9 rise=3 targ v(q) val=0.9 fall=1 td=4.9n
.control
run
set curplottitle="GudipatiAarya-2025102077-PartI-Q3-dff"
plot v(clk) v(d)+2 v(q)+4
.endc
.end
