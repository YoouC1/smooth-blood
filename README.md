# Smooth, in Blood

A from-scratch re-implementation of [**Smooth**](https://github.com/fursonek/smooth) — a glass
taskbar replacement for Windows — written in the [Blood](https://github.com/anomalyco/blood)
programming language (toolchain `0.0.21`).

The project mirrors the reference's **OS-free core** at full behavioural parity, provides a
deterministic headless renderer for every screen the desktop shell can draw, and ships a CLI
with the same surface as the original's non-interactive options. What cannot exist on Linux
(Windows taskbar hiding, Win32 window management, DirectComposition glass, clipboard hooks)
is listed honestly under [Platform gaps](#platform-gaps).

> Reference: `fursonek/smooth` @ `bb7839b2af36fa1b388bcac12f394ab8915d536e` (v0.4.0,
> GPL-3.0-only). This repository is a clean Blood port written while reading that source.
> It keeps the same licence and credits the original author.

## What is Smooth?

Smooth replaces the Windows taskbar with a floating **bar** of glass islands — apps, CPU / memory /
disk rings, clock, weather, AI plan limits, and a growable **pill** that shows whatever matters
right now (a media track, a timer, a copied code, a screenshot, a toast, a running agent, the
next meeting). Clicking the pill grows the **home panel** with clipboard (Win+V), to-dos, notes
and a month calendar. The Start menu, quick settings, Alt+Tab switcher, update flow and a
settings window are part of the same surface.

This port reproduces the *logic* and *drawing description* of all of that; see the parity table.

## How it was built

1. **REA analysis first.** [REA](https://github.com/morluto/rea) 7.2.0 (`rea import-reference-source`)
   inventoried the reference tree (162 entries, 138 files, 119 Rust tests) and the resulting
   evidence, module map, behavioural rules, CLI surface, data formats and portability split are
   written up in [`docs/REA_ANALYSIS.md`](docs/REA_ANALYSIS.md) (evidence JSON and markdown under
   [`docs/rea/`](docs/rea)).
2. **Port the portable core.** Every OS-free module of `crates/core` and the two supporting
   crates (`motion`, `shapes`) was re-implemented in Blood with tests, mirroring the reference's
   own unit tests and its `garbage.rs` property-style robustness tests with seeded fuzz tests.
3. **Render without a display.** The Windows-only shell layer (`compose`, `platform`, most of
   `shell`) is replaced by a scene description that a software rasterizer paints to PNG, so
   `smooth --render <view> out.png` works headlessly on any OS and produces byte-identical output.
4. **Keep the CLI.** `--version`, `--help`, `--render` (single view or `layers`), and
   `--claude-statusline` behave like the original. Windows-only flags report that they are
   unavailable instead of pretending.

## Repository layout

| Package | Mirrors | Responsibility |
|---|---|---|
| `packages/smooth-motion` | `crates/motion` | Interruptible springs and motion tokens |
| `packages/smooth-shapes` | `crates/shapes` | Colours, HSL/hex parsing, contrast, palettes, rounded rectangles |
| `packages/smooth-core` | `crates/core` | All OS-free logic: `agents`, `calc`, `codes`, `config`, `date`, `edit`, `feeds`, `i18n` (+ generated Polish table), `ics`, `jdom`, `layout`, `quickadd`, `release`, `removal`, `search`, `stash`, `store`, `tasks`, `toast`, `usage` |
| `packages/smooth-render` | `crates/compose` (drawing) | RGBA canvas, rounded rects, gradients, circles, rings, lines, 5×9 bitmap font, PNG writer (CRC-32, Adler-32, stored deflate, SHA-256 helper) |
| `packages/smooth-shell` | `crates/shell` (views, state) | Scene builder, 62 demo views, glass/content layer split, side/pill priority, search orchestration, side-bubble model |
| `packages/smooth-cli` | `crates/shell/src/main.rs` | The `smooth` command: version, help, render, layers, Claude Code status line |
| `packages/smooth-bench` | — | Benchmark harness over the core (used by `benchmarks/run.sh`) |
| `tools/gen_font.py` | — | Regenerates the bitmap font from DejaVu Sans Mono (Bitstream Vera licence) |
| `benchmarks/` | — | `run.sh` + recorded `RESULTS.md` and raw `results.txt` |
| `docs/` | — | `REA_ANALYSIS.md`, `VERIFICATION.md`, `rea/` evidence |

`workspace.blood` lists `packages/*` on toolchain `0.0.21`; `package.lock` pins the single
external dependency (`toml`, used only by `smooth-core`'s config parser).

## Build, test, run

Requires Blood 0.0.21 (`export PATH="$HOME/.blood/bin:$PATH"`).

```bash
# Type-check, lint and test everything (zero errors, zero warnings)
blood check
blood lint
blood test packages/smooth-motion
blood test packages/smooth-shapes
blood test packages/smooth-core
blood test packages/smooth-core --seeds 0:16   # seeded fuzz tests over parsers
blood test packages/smooth-render
blood test packages/smooth-shell
blood test packages/smooth-cli

# Build the CLI (release)
cd packages/smooth-cli && blood build --release -o ../../bin/smooth && cd ../..
bin/smooth --version        # Smooth 0.4.0
bin/smooth --help
```

## CLI

```
smooth [option]
  (nothing)     start, or open the settings of the running copy   (Windows only)
  --try         start beside the taskbar, hide nothing            (Windows only)
  --quit        end the running copy                              (Windows only)
  --restore     bring the Windows taskbar back                    (Windows only)
  --install     copy to your programs, with a shortcut            (Windows only)
  --uninstall   remove that copy                                  (Windows only)
  --render <view> out.png [light] [pl] [scale=…] [accent=#rrggbb]
  --render layers <folder> <view>…
  --claude-statusline
  --version
  --help, -h, /?
```

Examples:

```bash
bin/smooth --render bar out/bar.png
bin/smooth --render home out/home-pl.png pl
bin/smooth --render search:2+2 out/sum.png
bin/smooth --render home out/home-2x.png scale=2 light
bin/smooth --render layers out/layers bar home search
echo '{"model":{"display_name":"Opus 4.5"},"rate_limits":{"five_hour":{"used_percentage":62,"resets_at":1766700000},"seven_day":{"used_percentage":34,"resets_at":1767000000}}}' \
  | bin/smooth --claude-statusline
# Opus 4.5 · 5h 38% left · 7d 65% left
```

Unknown options exit `2` with the help text; an unknown view exits `2` with `unknown view: <name>`
on stderr; an unwritable output exits `1`.

### Render views

```
bar home month notes start search clips clips-pictures clips-search
clips-empty quick wifi bluetooth sound power switcher windows
carried update updating updated stuck welcome0 welcome1 welcome2
tip menu menu-start menu-uninstall shot pill-shot about newer code
weather settings-<page> widget-<island> pill-<mode>
```

Values after a colon reach the scene: `pill-volume:0.4`, `pill-timer:30`, `search:timer 10`.

`--render layers <folder> <view>…` writes `<folder>/<view>/glass.png`,
`<folder>/<view>/content.png`, `<folder>/<view>/layers.json` (draw counts) and a top-level
`<folder>/layers.json` listing every view.

## Benchmarks

Recorded on Linux x86_64, 8 vCPU, release build — details and raw output in
[`benchmarks/RESULTS.md`](benchmarks/RESULTS.md):

| Metric | Value |
|---|---:|
| Release binary | 620,952 bytes |
| `smooth --version` (whole process, median) | 0.73 ms |
| Peak RSS of one `--render home` | 17,992 KiB |
| `--render bar` / `--render home` | 36 ms / 195 ms |
| `calc.eval` throughput | ~3.1 M expressions/s |
| `quickadd` parse + duration | ~2.6 M calls/s |
| `search.score` | ~2.7 M scorings/s |
| `config.parse` | ~0.41 M configs/s |
| `ics.events` recurring quarter | ~284 calendars/s |
| Determinism | same command → byte-identical PNG |

Reproduce with `benchmarks/run.sh`.

## Parity with the reference

Full detail and evidence are in [`docs/REA_ANALYSIS.md`](docs/REA_ANALYSIS.md) §9. Summary:

| Feature | Reference | This repository | Proven by |
|---|---|---|---|
| Calculator (parser, functions, aliases) | `core/calc.rs` | `smooth-core/calc.blood` | `parsers_tests`, `fuzz_tests` |
| Quick-add dates, times, durations | `core/quickadd.rs` | `smooth-core/quickadd.blood` | `parsers_tests`, `fuzz_tests` |
| Search ranking, keywords, engine URLs | `core/search.rs` + `shell/search.rs` | `smooth-core/search.blood`, `smooth-shell/search.blood` | `parsers_tests`, `shell_tests` |
| Config TOML parse/repair/save, broken-file copy | `core/config.rs` | `smooth-core/config.blood` | `basic_tests`, `store_tests` |
| Stash (clipboard) model, pictures, search, trimming | `core/stash.rs` | `smooth-core/stash.blood` | `basic_tests`, `fuzz_tests` |
| To-dos, events, screen time storage | `core/store.rs` | `smooth-core/store.blood` | `store_tests` |
| Calendar / ICS parsing + RRULE expansion | `core/ics.rs` | `smooth-core/ics.blood` | `parsers_tests`, `fuzz_tests` |
| Feeds: towns, weather, GitHub contributions, VDF | `core/feeds.rs` | `smooth-core/feeds.blood` | `parsers_tests`, `fuzz_tests` |
| AI plan limits (Claude, Codex, T3, custom) | `core/usage.rs` | `smooth-core/usage.blood` | `parsers_tests`, `fuzz_tests` |
| Agent notices (T3 rows, background tasks, news) | `core/agents.rs` | `smooth-core/agents.blood` | `store_tests` |
| Toast XML → text/face | `core/toast.rs` | `smooth-core/toast.blood` | `parsers_tests`, `fuzz_tests` |
| Uninstall strings per installer family | `core/removal.rs` | `smooth-core/removal.blood` | `parsers_tests` |
| Release notes, versions, hashes | `core/release.rs` | `smooth-core/release.blood` | `basic_tests`, `fuzz_tests` |
| One-time code detection | `core/codes.rs` | `smooth-core/codes.blood` | `parsers_tests` |
| English + Polish strings (484 entries) | `core/i18n.rs`, `pl.txt` | `smooth-core/i18n.blood`, `pl_data.blood` | `basic_tests` |
| Text box editing with clusters | `core/edit.rs` | `smooth-core/edit.blood` | `basic_tests`, `fuzz_tests` |
| Date arithmetic and formatting | `core/date.rs` | `smooth-core/date.blood` | `basic_tests` |
| Taskbar order, bars layout, window landing | `core/layout.rs`, `core/tasks.rs` | `smooth-core/layout.blood`, `tasks.blood` | `basic_tests` |
| Springs and motion tokens | `crates/motion` | `smooth-motion/motion.blood` | `motion_tests` |
| Colours, palettes, contrast | `crates/shapes` | `smooth-shapes/color.blood`, `geom.blood` | `shapes_tests` |
| Bar, pill, home, start, clips, quick settings, switcher, update, welcome, settings, widget views | `shell/src/views/*` | `smooth-shell/views.blood` (62 views) | `shell_tests`, `--render` |
| Side visibility + pill priority | `shell/src/{overlay,state}.rs` | `smooth-shell/side.blood` | `shell_tests` |
| Headless `--render`, `--render layers` | `shell/src/render.rs` | `smooth-cli/main.blood`, `smooth-shell/render.blood` | `cli_tests` |
| `--claude-statusline` | `shell/src/install.rs` | `smooth-cli/main.blood` | `cli_tests` |
| `--version`, `--help`, unknown option `2` | `shell/src/main.rs` | `smooth-cli/main.blood` | `cli_tests` |

Test totals: **67** Blood tests (motion 6, shapes 4, core 42, render 4, shell 7, cli 4), plus
seeded property runs (`blood test packages/smooth-core --seeds 0:16`, 6 seeded tests).

## Platform gaps

The following parts of Smooth are Windows-specific and are **not** implemented in this port.
They are the only places where behaviour differs from the reference:

- **Taskbar replacement / shell integration** (`platform/src/taskbar.rs`, `wins.rs`,
  `shell/src/win.rs`): hiding and restoring the Windows taskbar, `--try`, `--restore`,
  `--quit`, `--guard`, `--watch`, `--handover`, single-instance handover. The CLI accepts the
  flags and prints that they are not available on this system.
- **Win32 window management and input** (`platform/src/{apps,keys,notify,web,privacy}.rs`,
  `shell/src/{input,overlay,uia}.rs`): Alt+Tab window enumeration, global hotkeys, UIA, Start
  menu enumeration. The switcher, Start and search views render with demo data instead.
- **DirectComposition glass and animation** (`crates/compose`): replaced by the software
  rasterizer; glass is approximated with tinted translucent layers.
- **Clipboard, media, audio, power, tray, wallpaper, screen-time and stats hooks**
  (`platform/src/{audio,clipboard,media,power,stats,wallpaper,tray}.rs`): the stash, pill,
  quick-settings and widget models exist in core and render with demo data, but nothing is
  read from or written to a real Windows desktop.
- **Installer, auto-update and self-install** (`crates/shell/src/{install,update}.rs`): the
  update screens render; downloading and swapping binaries is not built.
- **Interactive GUI window:** no native window is opened; every screen is reachable through
  `--render`. A `pkg/ui` Linux window is not included.
- **Images and icons:** the built-in 5×9 bitmap font and geometric icons stand in for the
  original's icon set and system fonts. Render output is deterministic but not pixel-identical
  to the Windows build.
- **Real time zone and locale data:** `ics` takes an explicit `to_local` function, Polish
  strings ship embedded, and `i18n` language is chosen per call instead of a process-wide flag.

Everything under `smooth-core`, `smooth-motion`, `smooth-shapes` and the shell *models*
(scene building, search results, side/pill logic) is OS-free and verified by tests.

## Licence

GPL-3.0-only. See [`LICENSE`](LICENSE). Smooth is GPL-3.0-only; its `motion`, `shapes` and
`compose` crates are additionally offered under MIT/Apache-2.0. The bitmap font in
`packages/smooth-render/font.blood` is derived from DejaVu Sans Mono (Bitstream Vera licence)
by `tools/gen_font.py`. No assets from the reference repository (images, film files) are
included.

Credits: original Smooth design and code by [fursonek](https://github.com/fursonek);
analysis by [REA](https://github.com/morluto/rea); this port written in Blood.

## 中文简介

这是对 Windows 玻璃任务栏替代品 **Smooth**（fursonek/smooth @ `bb7839b`，v0.4.0）的 Blood 0.0.21
重写版本。所有与操作系统无关的核心逻辑（计算器、快速添加、搜索排序、配置、剪贴板历史、待办、
日历/ICS、天气与 GitHub 数据、AI 用量限额、代理通知、Toast 通知、安装卸载识别、版本发布、
一次性验证码、英文/波兰文翻译、文本编辑、日期、任务栏布局与弹簧动画）均已移植并通过测试。

- 构建：`cd packages/smooth-cli && blood build --release -o ../../bin/smooth`
- 渲染任意界面（无需显示器）：`bin/smooth --render home out/home.png [pl] [light] [scale=2]`
- 分层输出：`bin/smooth --render layers out/layers bar home search`
- 测试：`blood test packages/<name>`，属性测试：`blood test packages/smooth-core --seeds 0:16`
- 基准：`benchmarks/run.sh`，结果见 `benchmarks/RESULTS.md`
- 许可：GPL-3.0-only；参考实现：<https://github.com/fursonek/smooth>

Windows 专有部分（任务栏隐藏、Win32 窗口管理、DirectComposition 玻璃、剪贴板/媒体/电源等系统
接入、安装与自动更新、原生交互式窗口）未实现，已在 [Platform gaps](#platform-gaps) 中如实列出。
