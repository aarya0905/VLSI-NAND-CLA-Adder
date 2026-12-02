import sys, re
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt


def read_vcd(path):
    ids, scope, sigs = {}, [], {}
    t = 0
    with open(path) as f:
        it = iter(f.read().split("\n"))
        for line in it:
            line = line.strip()
            if line.startswith("$scope"):
                scope.append(line.split()[2])
            elif line.startswith("$upscope"):
                scope.pop()
            elif line.startswith("$var"):
                p = line.split()
                w, code, name = int(p[2]), p[3], p[4]
                full = ".".join(scope + [name])
                ids.setdefault(code, []).append(full)
                sigs[full] = dict(width=w, ch=[])
            elif line.startswith("#"):
                t = int(line[1:])
            elif line and line[0] in "01xzXZ" and not line.startswith("$"):
                v, code = line[0], line[1:]
                for n in ids.get(code, []):
                    sigs[n]["ch"].append((t, v))
            elif line.startswith("b"):
                v, code = line[1:].split()
                for n in ids.get(code, []):
                    sigs[n]["ch"].append((t, v))
    return sigs


def val(v):
    try:
        return int(v, 2)
    except ValueError:
        return None


def plot(vcd, signals, out, title, t0=0, t1=None, unit=1000, annotations=(), labels=None, figw=14):
    S = read_vcd(vcd)
    tend = max(c[-1][0] for c in (S[s]["ch"] for s in signals) if c)
    t1 = t1 or tend
    fig, ax = plt.subplots(figsize=(figw, 0.55 * len(signals) + 1.4))
    for row, name in enumerate(signals):
        y0 = len(signals) - 1 - row
        sg = S[name]
        ch = sg["ch"] + [(t1, sg["ch"][-1][1])]
        lab = (labels or {}).get(name, name.split(".")[-1])
        ax.text(t0 / unit - (t1 - t0) / unit * 0.01, y0 + 0.35, lab, ha="right", va="center", fontsize=9)
        for (ta, va), (tb, _) in zip(ch[:-1], ch[1:]):
            ta, tb = max(ta, t0), min(tb, t1)
            if tb <= ta:
                continue
            xa, xb = ta / unit, tb / unit
            if sg["width"] == 1:
                y = y0 + (0.7 if va == "1" else 0.0)
                ax.plot([xa, xb], [y, y], color="#1f77b4", lw=1.4)
                ax.plot([xa, xa], [y0, y0 + 0.7], color="#1f77b4", lw=0.6, alpha=0.5)
            else:
                ax.fill([xa, xa + 0.02 * (xb - xa), xb - 0.02 * (xb - xa), xb, xb - 0.02 * (xb - xa), xa + 0.02 * (xb - xa)],
                        [y0 + 0.35, y0 + 0.7, y0 + 0.7, y0 + 0.35, y0, y0], fc="#dbe9f6", ec="#1f77b4", lw=0.8)
                v = val(va)
                if (xb - xa) > (t1 - t0) / unit * 0.018:
                    ax.text((xa + xb) / 2, y0 + 0.35, "x" if v is None else format(v, "0%dX" % ((sg["width"] + 3) // 4)),
                            ha="center", va="center", fontsize=7.5)
    for tx, text in annotations:
        ax.axvline(tx / unit, color="#d62728", ls="--", lw=0.8)
        ax.text(tx / unit, len(signals) + 0.05, text, color="#d62728", fontsize=8, ha="center", va="bottom")
    ax.set_xlim(t0 / unit, t1 / unit)
    ax.set_ylim(-0.3, len(signals) + 0.6)
    ax.set_yticks([])
    ax.set_xlabel("time (ns)")
    ax.set_title(title)
    for s in ("left", "right", "top"):
        ax.spines[s].set_visible(False)
    fig.tight_layout()
    fig.savefig(out, dpi=150)
    plt.close(fig)
