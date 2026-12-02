tb_dff_setup
.include ../tech/TSMC_180nm.txt
.include netlists/dff.sp
.option method=gear reltol=1e-4
Vdd vdd 0 1.8

.include netlists/INVL.sp
.param ts=400p
Vclk clk 0 PULSE(0 1.8 0.975n 50p 50p 0.95n 2n)
Vd d 0 PWL(0 1.8 {5n-ts} 1.8 {5n-ts+50p} 0)
X1 d clk q vdd 0 dff
Xload q qload vdd 0 INVL
.tran 1p 8n
.control
run
foreach tsv 400p 300p 250p 220p 200p 180p 160p 140p 120p 100p 50p
  alterparam ts = $tsv
  reset
  run
  meas tran tcq trig v(clk) val=0.9 rise=3 targ v(q) val=0.9 fall=1 td=4.9n
  echo "ts = $tsv"
  print tcq
end
set curplottitle="GudipatiAarya-2025102077-PartI-Q4-setup"
plot v(clk) v(d)+2 v(q)+4 xlimit 4.5n 6.5n
.endc
.end
