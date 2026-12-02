import sys, os, re, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vcdplot import plot
tb = sys.argv[1]
outdir = os.path.abspath(sys.argv[2])
os.makedirs(outdir, exist_ok=True)
here = os.path.dirname(os.path.abspath(__file__))
sim = os.path.join(here, "..", "sim")
sigs = [re.sub(r"\[.*\]", "", l.strip()) for l in open(os.path.join(here, tb + ".gtkw")) if l.startswith("tb_")]
win = {"tb_cla4": (0, 120000), "tb_dff": (0, 300000), "tb_top4": (2540000, 2600000), "tb_simd8": (0, 160000)}[tb]
out = os.path.join(outdir, tb + ".png")
names = {"tb_cla4.s1": "s (behavioural)", "tb_cla4.co1": "cout (behavioural)", "tb_cla4.s2": "s (NAND)", "tb_cla4.co2": "cout (NAND)",
         "tb_dff.q1": "q (6-NAND)", "tb_dff.q2": "q (normal flop)",
         "tb_top4.dut.a_r": "a_r (input reg)", "tb_top4.dut.b_r": "b_r (input reg)", "tb_top4.dut.s": "s (adder)",
         "tb_top4.s": "s_q (output reg)", "tb_top4.co": "cout_q (output reg)",
         "tb_simd8.s2": "s", "tb_simd8.x2": "cout0", "tb_simd8.co2": "cout"}
plot(os.path.join(sim, tb + ".vcd"), sigs, out, "GudipatiAarya-2025102077 " + tb, *win, labels=names)

