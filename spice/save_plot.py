import sys, os, re, subprocess
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
tb = os.path.abspath(sys.argv[1])
outdir = os.path.abspath(sys.argv[2])
os.makedirs(outdir, exist_ok=True)
d = os.path.dirname(tb)
src = open(tb).read()
title = re.search(r'curplottitle="([^"]*)"', src).group(1)
line = re.search(r"^plot (.*)$", src, re.M).group(1)
line = re.sub(r"\s*(xlimit|ylimit)\s+\S+\s+\S+", "", line)
vecs = [re.sub(r"\+\d+$", "", v) for v in line.split()]
tmp = os.path.join(d, "_plot_tmp.sp")
out = os.path.join(d, "_plot_tmp.dat")
body = re.sub(r"^plot .*$", "wrdata " + out + " " + " ".join(vecs), src, flags=re.M)
body = re.sub(r"^set curplottitle.*$", "", body, flags=re.M)
open(tmp, "w").write(body)
r = subprocess.run(["ngspice", "-b", tmp], cwd=d, capture_output=True, text=True)
a = np.loadtxt(out)
if a.ndim == 1: a = a[None, :]
fig, ax = plt.subplots(len(vecs), 1, figsize=(10, 1.3 * len(vecs) + 1), sharex=True)
ax = np.atleast_1d(ax)
for i, v in enumerate(vecs):
    ax[i].plot(a[:, 2 * i] * 1e9, a[:, 2 * i + 1])
    ax[i].set_ylabel(v.replace("v(", "").replace(")", ""), rotation=0, labelpad=25)
    ax[i].set_ylim(-0.2, 2.0)
ax[0].set_title(title); ax[-1].set_xlabel("time (ns)")
plt.tight_layout()
png = os.path.join(outdir, os.path.basename(tb).replace(".sp", ".png"))
plt.savefig(png, dpi=130)
os.remove(tmp); os.remove(out)
print("image saved: " + os.path.relpath(png))
