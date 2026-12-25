#!/usr/bin/env bash
# Reproducible benchmark run for smooth-blood. Writes benchmarks/results.txt and prints it.
# Usage: benchmarks/run.sh [reps]   (default 10 process runs per view)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
export PATH="$HOME/.blood/bin:$PATH"
REPS="${1:-10}"
OUT="benchmarks/results.txt"
BENCH_OUT="bench-out"
rm -rf "$BENCH_OUT"
mkdir -p "$BENCH_OUT" "$ROOT/bin"

python3 - "$REPS" "$OUT" <<'PY'
import os, subprocess, sys, time, platform, statistics

reps = int(sys.argv[1])
out_path = sys.argv[2]
root = os.getcwd()
bin_smooth = os.path.join(root, "bin", "smooth")
bin_bench = os.path.join(root, "bin", "smooth-bench")
out_dir = os.path.join(root, "bench-out")
lines = []
def say(s=""):
    print(s)
    lines.append(s)

def run(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, **kw)

say("smooth-blood benchmark run")
say("date: " + time.strftime("%Y-%m-%d %H:%M:%S UTC", time.gmtime()))
say("host: " + platform.platform() + " / " + platform.machine())
say("cpus: " + str(os.cpu_count()))
v = run(["blood", "--version"])
say("blood: " + (v.stdout.strip() or v.stderr.strip()))
say("")

# Build (release) both binaries.
for pkg, entry, out in (("smooth-cli", "smooth.cli.main", "smooth"), ("smooth-bench", "bench.main", "smooth-bench")):
    t0 = time.perf_counter()
    r = run(["blood", "build", "--release", "-o", os.path.join(root, "bin", out)], cwd=os.path.join(root, "packages", pkg))
    dt = time.perf_counter() - t0
    if r.returncode != 0:
        say("build failed for " + pkg + ": " + r.stderr)
        sys.exit(1)
    say(f"build {pkg} (release): {dt*1000:.0f} ms -> {os.path.getsize(os.path.join(root,'bin',out))} bytes")
say("")

def timed(cmd, n):
    ts = []
    for _ in range(n):
        t0 = time.perf_counter()
        r = run(cmd)
        ts.append(time.perf_counter() - t0)
        assert r.returncode == 0, (cmd, r.returncode, r.stderr)
    ts_ms = [t * 1000 for t in ts]
    return statistics.median(ts_ms), min(ts_ms)

say(f"process runs ({reps} each): median [min] ms")
for label, args in (("--version", ["--version"]), ("--help", ["--help"])):
    med, mn = timed([bin_smooth] + args, reps)
    say(f"  smooth {label:10s} {med:7.2f} [{mn:6.2f}]")
views = ["bar", "home", "month", "start", "search", "clips", "quick", "update", "switcher", "settings-general", "widget-ai", "weather", "pill-music", "welcome0"]
for view in views:
    args = ["--render", view, os.path.join(out_dir, view + ".png")]
    med, mn = timed([bin_smooth] + args, reps)
    say(f"  --render {view:16s} {med:7.2f} [{mn:6.2f}]")
med, mn = timed([bin_smooth, "--render", "home", os.path.join(out_dir, "home_2x.png"), "scale=2", "pl"], reps)
say(f"  --render home scale=2 pl {med:7.2f} [{mn:6.2f}]")
med, mn = timed([bin_smooth, "--render", "home", os.path.join(out_dir, "home_light.png"), "light"], reps)
say(f"  --render home light     {med:7.2f} [{mn:6.2f}]")
med, mn = timed([bin_smooth, "--render", "layers", os.path.join(out_dir, "layers"), "bar", "home", "search"], max(3, reps // 2))
say(f"  --render layers (3 views) {med:7.2f} [{mn:6.2f}]")
say("")

# Peak memory of one render measured in a fresh process so only that child counts (Linux KiB).
rss = run(["python3", "-c", "import resource,subprocess,sys; subprocess.run(sys.argv[1:], check=True); print(resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)", bin_smooth, "--render", "home", os.path.join(out_dir, "rss.png")])
say("peak RSS of one --render home: " + rss.stdout.strip() + " KiB")
say("")

say("micro-benchmarks (smooth-bench, loop = 10000):")
r = run([bin_bench])
if r.returncode != 0:
    say("smooth-bench failed: " + r.stderr)
else:
    for l in r.stdout.strip().splitlines():
        say("  " + l)
say("")
say("output sizes:")
sizes = {f: os.path.getsize(os.path.join(out_dir, f)) for f in sorted(os.listdir(out_dir)) if f.endswith(".png")}
say("  PNG sizes: " + ", ".join(f"{k}={v}" for k, v in list(sizes.items())[:8]) + ", ...")
say("  binary: bin/smooth=" + str(os.path.getsize(bin_smooth)) + " bytes")
say("")
say("determinism: same command twice")
h = []
for i in range(2):
    p = os.path.join(out_dir, f"det{i}.png")
    run([bin_smooth, "--render", "home", p])
    import hashlib
    h.append(hashlib.sha256(open(p, "rb").read()).hexdigest())
say("  sha256(home.png) #1 " + h[0])
say("  sha256(home.png) #2 " + h[1])
say("  identical: " + str(h[0] == h[1]))

open(out_path, "w").write("\n".join(lines) + "\n")
PY
