tb_gates
.include ../tech/TSMC_180nm.txt
.include netlists/INV.sp
.include netlists/NAND2.sp
.include netlists/NAND3.sp
.include netlists/NAND4.sp
.include netlists/INVL.sp
Vdd vdd 0 1.8
Va a 0 PULSE(0 1.8 1n 50p 50p 2n 4n)
X1 a y1 vdd 0 INV
X2 a vdd y2 vdd 0 NAND2
X3 a vdd vdd y3 vdd 0 NAND3
X4 a vdd vdd vdd y4 vdd 0 NAND4
XL1 y1 l1 vdd 0 INVL
XL2 y2 l2 vdd 0 INVL
XL3 y3 l3 vdd 0 INVL
XL4 y4 l4 vdd 0 INVL
.tran 1p 6n
.control
run
meas tran inv_fall   trig v(a) val=0.9 rise=1 targ v(y1) val=0.9 fall=1
meas tran inv_rise   trig v(a) val=0.9 fall=1 targ v(y1) val=0.9 rise=1
meas tran nand2_fall trig v(a) val=0.9 rise=1 targ v(y2) val=0.9 fall=1
meas tran nand2_rise trig v(a) val=0.9 fall=1 targ v(y2) val=0.9 rise=1
meas tran nand3_fall trig v(a) val=0.9 rise=1 targ v(y3) val=0.9 fall=1
meas tran nand3_rise trig v(a) val=0.9 fall=1 targ v(y3) val=0.9 rise=1
meas tran nand4_fall trig v(a) val=0.9 rise=1 targ v(y4) val=0.9 fall=1
meas tran nand4_rise trig v(a) val=0.9 fall=1 targ v(y4) val=0.9 rise=1
set curplottitle="GudipatiAarya-2025102077 gate delays"
plot v(a) v(y1)+2 v(y2)+4 v(y3)+6 v(y4)+8
.endc
.end
