# Benchmarks

All numbers below were measured with `benchmarks/run.sh` on the machine that built this
repository; the raw output of the recorded run lives in [`results.txt`](results.txt).
Re-run the script on your own machine to compare:

```bash
benchmarks/run.sh          # 10 process runs per view, writes benchmarks/results.txt
benchmarks/run.sh 30       # more repetitions for tighter medians
```

Environment of the recorded run: Linux 6.12 x86_64 (glibc 2.41), 8 vCPU, Blood 0.0.21
(`#ecd70744`), release builds.

## Process runs (whole process, 10 runs each, median [min] ms)

| Command | Median | Min |
|---|---:|---:|
| `smooth --version` | 0.73 | 0.54 |
| `smooth --help` | 0.64 | 0.54 |
| `smooth --render bar` | 36.2 | 35.8 |
| `smooth --render home` | 195.4 | 192.2 |
| `smooth --render month` | 193.9 | 188.6 |
| `smooth --render start` | 116.1 | 114.9 |
| `smooth --render search` | 122.4 | 114.1 |
| `smooth --render clips` | 98.9 | 96.9 |
| `smooth --render quick` | 43.0 | 42.8 |
| `smooth --render update` | 57.3 | 56.3 |
| `smooth --render switcher` | 88.2 | 87.6 |
| `smooth --render settings-general` | 116.8 | 115.8 |
| `smooth --render widget-ai` | 22.0 | 21.5 |
| `smooth --render weather` | 41.7 | 41.3 |
| `smooth --render pill-music` | 23.2 | 22.7 |
| `smooth --render welcome0` | 40.3 | 39.8 |
| `smooth --render home scale=2 pl` | 438.3 | 431.2 |
| `smooth --render home light` | 194.6 | 191.2 |
| `smooth --render layers <dir> bar home search` | 488.7 | 487.4 |

Every render time includes process start, building the scene, software rasterisation,
PNG encoding (stored deflate, so size grows with pixel count), and writing the file.
`--version` and `--help` are pure process start-up: under a millisecond.

## Memory and size

| Metric | Value |
|---|---:|
| `bin/smooth` release binary | 620,952 bytes |
| Peak RSS of one `--render home` (1200×820) | 17,992 KiB |
| `bar.png` (1440×180) | 1,037,123 bytes |
| `home.png` (1200×820) | 3,937,188 bytes |
| `home.png` with `scale=2` (2400×1640) | 15,746,908 bytes |

## Core throughput (`smooth-bench`, loop = 10 000)

| Workload | Count | Time | Rate |
|---|---:|---:|---:|
| `calc.eval` (six expressions) | 60,000 | 19.4 ms | 3,095 k/s |
| `quickadd.parse` + `duration` | 80,000 | 31.2 ms | 2,563 k/s |
| `search.score` | 160,000 | 59.7 ms | 2,679 k/s |
| `ics.events` (recurring rule, quarter) | 1,000 | 3.5 ms | 284 k/s |
| `config.parse` (realistic `config.toml`) | 10,000 | 24.5 ms | 408 k/s |
| `scene.full` 1440×180 through the rasterizer | 100 frames | 1,132 ms | 0.1 k/s (≈11 ms/frame) |

The parser numbers are the OS-free core running single-threaded in release mode; the
rasterizer is a straightforward software renderer (coverage anti-aliasing per pixel)
intended for the headless `--render` path, not for a 60 fps window.

## Determinism

Rendering the same command twice produces byte-identical PNGs:

```
sha256(home.png) #1 a9d42c002d16c67caa3be7e13c9b15aacb0225b6d3fe1ff335d964bb63a51c5c
sha256(home.png) #2 a9d42c002d16c67caa3be7e13c9b15aacb0225b6d3fe1ff335d964bb63a51c5c
```

## Reference comparison

The reference project's README quotes Windows numbers (3.1 MB exe, 120–150 ms to the bar,
25 MB private memory, 0.4–0.9 % idle CPU). Those were measured on Windows with
DirectComposition and cannot be compared like-for-like with a Linux software renderer.
For orientation only: our release executable is ~0.62 MB, a full bar render takes ~36 ms
and a home panel render ~195 ms including PNG encoding, and the renderer peaks at ~18 MB RSS.
Idle CPU is not applicable to a CLI process that exits after each command.
