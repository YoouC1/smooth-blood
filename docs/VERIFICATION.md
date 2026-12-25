# Verification

Every command below was run in this repository on the recorded machine (Linux x86_64,
Blood 0.0.21, REA 7.2.0). Outputs are pasted verbatim from the runs.

## Tooling

```
$ blood --version
blood 0.0.21 (#ecd70744, store vintage #84dcf744)

$ rea --version
7.2.0
```

## REA evidence reproduces

```
$ rea import-reference-source /workspace/smooth-ref --detail summary --outline-depth 3 --json > /tmp/rea-summary.json
$ cmp /tmp/rea-summary.json docs/rea/smooth-source-summary.json && echo "summary identical"
summary identical

$ rea import-reference-source /workspace/smooth-ref --json > /tmp/rea-full.json
$ cmp /tmp/rea-full.json docs/rea/smooth-source-full.json && echo "full identical"
full identical
```

Evidence recorded in `docs/REA_ANALYSIS.md`: manifest_id
`hsm_1973c1f197f4e2d4701b25160865b20af2e1389ad3ee108c1e306976f501c0a1`,
graph_sha256 `dfcb893f3b8a15ac689160da4607c984e8dcd964144f807d7bf278eafbae774d`,
root_sha256 `99613422e0eda7a046985b11eeb1accfc6e93410b33235196c503aaada6b0e08`.

## Type-check, lint, tests

```
== blood --version
blood 0.0.21 (#ecd70744, store vintage #84dcf744)
== rea --version
7.2.0
== blood check
ok: check
== blood lint
advice lines: 160 / warnings: 0 / errors: 0
== blood test packages/smooth-motion
ok listed=0 picked=6 executed=0 passed=6 failed=0 skipped=0 refused=0 cached=6
== blood test packages/smooth-shapes
ok listed=0 picked=4 executed=0 passed=4 failed=0 skipped=0 refused=0 cached=4
== blood test packages/smooth-core
ok listed=0 picked=42 executed=3 passed=42 failed=0 skipped=0 refused=0 cached=39
== blood test packages/smooth-core --seeds 0:16
ok listed=0 picked=6 executed=6 passed=6 failed=0 skipped=36 refused=0
== blood test packages/smooth-render
ok listed=0 picked=4 executed=0 passed=4 failed=0 skipped=0 refused=0 cached=4
== blood test packages/smooth-shell
ok listed=0 picked=7 executed=1 passed=7 failed=0 skipped=0 refused=0 cached=6
== blood test packages/smooth-cli
ok listed=0 picked=4 executed=2 passed=4 failed=0 skipped=0 refused=0 cached=2
```

`blood lint` reports **0 errors and 0 warnings**; it prints 160 advisory notes
(`needless_clone`, mostly where a copy is required by the borrowing rules).

Whole workspace in one go:

```
$ blood check && blood lint >/dev/null && blood test && (cd packages/smooth-cli && blood build --release -o ../../bin/smooth)
ok: check
ok listed=0 picked=67 executed=6 passed=67 failed=0 skipped=0 refused=0 cached=61
ok: built smooth.cli.main -> /workspace/smooth-blood/bin/smooth
```

## CLI build and behaviour

```
== build CLI
ok: built smooth.cli.main -> /workspace/smooth-blood/bin/smooth
binary bytes: 620952
== bin/smooth --version
Smooth 0.4.0
== bin/smooth --help
smooth [option]
  (nothing)     start, or open the settings of the running copy
  --try         start beside the Windows taskbar: nothing is hidden, no keys are taken
== unknown option
exit=2
== render every view
rendered=62 failed=0
variants ok
== png headers
bar.png (1440, 180) RGBA
home.png (1200, 820) RGBA
search.png (900, 740) RGBA
home_pl.png (1200, 820) RGBA
home_light.png (1200, 820) RGBA
bar_2x.png (2880, 360) RGBA
== unknown view
unknown view: nope
exit=2
== layers
out/layers/bar/content.png
out/layers/bar/glass.png
out/layers/bar/layers.json
out/layers/home/content.png
out/layers/home/glass.png
out/layers/home/layers.json
out/layers/layers.json
out/layers/search/content.png
out/layers/search/glass.png
out/layers/search/layers.json
{
  "views": [
    { "dir": "bar", "width": 1440, "height": 180, "draws": 56 },
    { "dir": "home", "width": 1200, "height": 820, "draws": 78 },
    { "dir": "search", "width": 900, "height": 740, "draws": 16 }
  ]
}
== claude statusline
Opus 4.5 · 5h 38% left · 7d 65% left
exit=0
== determinism
      2 a9d42c002d16c67caa3be7e13c9b15aacb0225b6d3fe1ff335d964bb63a51c5c
```

## Benchmarks

```
$ benchmarks/run.sh 10
```

The full output of that run is committed as [`benchmarks/results.txt`](../benchmarks/results.txt)
and summarised in [`benchmarks/RESULTS.md`](../benchmarks/RESULTS.md). Headline values of the
recorded run: release binary 620,952 bytes, `--version` median 0.73 ms, peak RSS of one
`--render home` 17,992 KiB, `--render bar` 36 ms, `--render home` 195 ms, `calc.eval` ~3.1 M
expressions/s, identical PNG hashes across two renders.

## Software renderer sample file

```
$ ./bin/smooth --render bar out/bar.png && file out/bar.png
out/bar.png: PNG image data, 1440 x 180, 8-bit/color RGBA, non-interlaced
```

(At the time of writing the sample files live in the ignored `out/` directory; regenerate
them with the command above.)

## pkg/ui window attempt

`pkg/ui` resolves (`ui`, `ui.app`) and a minimal app builds on this machine with
`blood build --release`, but the host cannot open a window:

```
ui linux: built without Wayland/XCB/xkbcommon headers; native window host unavailable
```

The machine has the runtime libraries but not the `-dev` headers (`xcb/xcb.h`,
`wayland-client.h`, `xkbcommon/xkbcommon.h` are absent), so no live window could be
verified here. No unverified UI package is committed; every screen is reachable through
the headless renderer instead. This limitation is stated in the README under
[Platform gaps](../README.md#platform-gaps).

## Reference comparison

`rustc --version` on the reference machine is 1.85.1 while `fursonek/smooth` declares
`rust-version = "1.90"`, and the reference shell is Windows-only (Win32/DirectComposition),
so it could not be built or run here. Differential checks were therefore done against the
reference's own unit-test expectations and documented behaviour, which are quoted in
`docs/REA_ANALYSIS.md` §7 and §9; no comparison was fabricated.

## Git state

```
$ git log --oneline
2998baf docs: README, benchmark harness and verification record; add smooth-bench
a3a1028 feat(render,shell,cli): software renderer, 62 demo views, layer split and smooth CLI
2a187a0 feat(core): Blood port of smooth motion, shapes and all OS-free core modules with tests
d7f54dd docs: REA analysis of fursonek/smooth
475aa6b chore: scaffold smooth-blood with REA integration and Capy brief

$ git status --short
(clean)
```
