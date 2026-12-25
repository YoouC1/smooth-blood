# CAPY_BRIEF — smooth-blood

Goal: use **REA** first to analyse **fursonek/smooth**, then build a world-class, zero-error **Blood 0.0.21** re-implementation of it, ready to open-source. Work autonomously and finish every step with verified commands.

## 0. Ground rules

- Project: `/workspace/smooth-blood` (git, branch `main`).
- Reference (read-only): `/workspace/smooth-ref` = https://github.com/fursonek/smooth @ `bb7839b2af36fa1b388bcac12f394ab8915d536e` (v0.4.0). Never edit it.
- Blood: `/home/box/.blood/bin/blood` → `blood 0.0.21`. Clang 19.1.7 + lld installed. If `blood` is not on PATH: `export PATH="$HOME/.blood/bin:$HOME/.local/bin:$PATH"`.
- Do **not** start or use `mihomo` or any proxy. Do not kill processes you did not start.
- Do **not** push to GitHub and do not run `gh auth login`. `gh` is not logged in; publishing happens later. Make clean local commits.
- No errors allowed. Do not claim a feature, test or benchmark that you did not actually run. Mark anything not verified as unverified.
- Commit in small, meaningful steps. Author identity if git asks: `ytiomin <ytiomin@users.noreply.github.com>` (set locally for this repo only).

## 1. Confirm REA is integrated

1. `rea --version` → `7.2.0`.
2. Read `.agents/skills/reverse-engineer-anything/SKILL.md` and its `references/evidence-workflows.md`.
3. `.mcp.json` declares the stdio server `/home/box/.local/bin/rea --mcp` (verified: server `rea` 7.2.0, 288 tools). If your client does not load project MCP servers, the CLI is equivalent.
4. Record the integration check in `docs/REA_ANALYSIS.md` (versions, commands).

## 2. Analyse smooth with REA FIRST, before writing Blood code

REA treats a source tree as *historical reference*. Use it to build an evidence-backed inventory, then read the source to extract behaviour. `rea analyze` on this directory routes to the JavaScript analyzer (it only looked at `film/win/w.html`), so do not rely on it here.

Run and save under `docs/rea/`:

```bash
cd /workspace/smooth-blood
rea import-reference-source /workspace/smooth-ref --detail summary --outline-depth 3 --json > docs/rea/smooth-source-summary.json
rea import-reference-source /workspace/smooth-ref --json > docs/rea/smooth-source-full.json
rea import-reference-source /workspace/smooth-ref --format md > docs/rea/smooth-source-full.md   # if the format is accepted; otherwise skip
```

Already seeded: `docs/rea/smooth-source-summary.json` and `docs/rea/smooth-source-full.json` (162 entries, 138 files, git head bb7839b, languages Rust/Markdown/Python/TOML/…). Re-run them to confirm they reproduce.

Then, guided by the REA inventory, read `/workspace/smooth-ref/README.md`, `docs/DESIGN.md`, `CONTRIBUTING.md`, `CHANGELOG.md` and every crate, and write **`docs/REA_ANALYSIS.md`** containing:

1. REA evidence used (command, evidence ids / manifest ids / root sha256 from the JSON).
2. Module map of the six crates and their responsibilities:
   - `motion` — interruptible springs and motion tokens (MIT/Apache-2.0).
   - `shapes` — colours, wallpaper palettes, rectangles (MIT/Apache-2.0).
   - `compose` — glass, shadows, text, moving parts on the Windows compositor (MIT/Apache-2.0).
   - `core` — OS-free logic: agents, calc, codes, config, date, edit, feeds, i18n, ics, layout, quickadd, release, removal, search, stash, store, tasks, toast, usage; Polish strings in `pl.txt`.
   - `platform` — Windows: agents, apps, audio, clipboard, files, image, keys, media, net, notify, power, privacy, sqlite, stats, taskbar, tray, util, wallpaper, web, wins.
   - `shell` — state, views (bar, clips, home, menu, quick, settings, start, switcher, update, welcome, widgets), input, overlay, render, install, update, guard.
3. Feature inventory (bar islands, pill → home panel, clipboard Win+V, screenshots, Start/search with sums and keyword commands, Alt+Tab switcher, quick settings, AI plan limits, T3 Code agent notices, settings, i18n, themes, auto-hide, updates, install/uninstall, `--try`/`--restore`).
4. Behavioural rules from DESIGN.md (taskbar always recoverable, idle = no work, compositor-driven motion, OS-free logic in core, no injection).
5. CLI surface: `--try`, `--render <view> out.png [light] [pl] [scale=…] [wall=…]`, `--render layers …`, `--guard`, `--watch`, `--handover`, `--restore`, `--quit`, `--install`, `--uninstall`, `--claude-statusline`, `--version`, `--help`; env `SMOOTH_HOME`, `SMOOTH_SCREEN`, `SMOOTH_TEST`.
6. Data files and formats (`config.toml`, `todos.json`, `events.json`, `stash.json`, …) and parsers (calc, quickadd dates, ics, feeds, usage/AI limits, search ranking).
7. Existing tests: 119 `#[test]` in the reference, including `crates/core/tests/garbage.rs` fuzz-like parser tests. List what they cover.
8. A **portability split**: what is OS-free logic (portable, must reach full parity) versus Windows-only shell integration (taskbar replacement, Win32 hooks-free window management, DirectComposition). Decide and justify the Linux/Blood target for the shell layer (Blood `pkg/ui` supports native windows on Linux; `xvfb-run` is available for headless GUI checks).
9. A **parity checklist** table: feature → reference location → planned Blood package/module → test that will prove it.
10. Performance targets from the README (3.1 MB exe, 120–150 ms to bar, 25 MB private memory, 0.4–0.9 % idle CPU) as comparison points, noting they were measured on Windows.

Optionally, if useful, use `rea build-reconstruction-obligation-ledger` / `rea evaluate-reconstruction-coverage` to track parity obligations; keep the ledger under `docs/rea/`.

Commit: `docs: REA analysis of fursonek/smooth`.

## 3. Design and implement in Blood

Based on `docs/REA_ANALYSIS.md`:

- Clean modular Blood workspace: `workspace.blood` with `toolchain: "0.0.21"`, one package per responsibility, mirroring the reference split where it makes sense (e.g. `smooth-motion`, `smooth-shapes`, `smooth-core`, `smooth-render`, `smooth-platform`, `smooth-shell`/`smooth-cli`). Follow `blood guide packages`, `blood guide style`, `blood guide naming`.
- Read the Blood skill at `/home/box/.blood/default/share/skill/SKILL.md` before coding.
- **Feature parity** for all OS-free logic and for the product behaviour a user sees: bar model and islands, pill/home panel state, clipboard/stash model, search (apps, sums via calc, keyword commands, dates via quickadd), to-dos, calendar/ICS, AI usage limits parsing, config, i18n (English + Polish), springs/motion, colours/palettes, layout.
- Provide a headless path equivalent to `smooth --render <view> out.png` so views can be rendered and compared without a display, and a Linux desktop window path with Blood `pkg/ui` where feasible (test under `xvfb-run`). Windows-only integrations that cannot exist on Linux must be listed honestly in the README as platform gaps, with the closest Linux behaviour if one is implemented.
- Where Blood shines, aim for measurable advantages (startup time, memory, binary size, idle CPU, parser throughput) without bloating the product. AI-native touches only if natural (e.g. the existing AI plan-limit / agent-notice features), no gimmicks.
- Quality bar: `blood check`, `blood lint`, `blood test`, `blood build` all pass with **zero errors and zero warnings**. Use property-based tests (`blood test --seeds`) for parsers, mirroring the reference's garbage tests.

## 4. Tests and benchmarks

- Unit tests for every core module; integration tests for CLI flags, config round-trips, data files, search, rendering output (PNG exists, dimensions, deterministic hash where possible).
- Differential checks against the reference where possible: feed the same inputs (calc expressions, quickadd phrases, search queries, config files, ICS) to both implementations and compare outputs. The box has `rustc 1.85.1`; Smooth declares `rust-version = "1.90"`, so building the reference may need a newer toolchain. If the reference cannot be built or run on Linux (it is Windows-only), say so and compare against reference unit-test expectations and documented behaviour instead. Never fake a comparison.
- Reproducible benchmarks in `benchmarks/` with a script (`benchmarks/run.sh`) and results in `benchmarks/RESULTS.md`: startup/`--version` latency, binary size, peak RSS, core parser throughput, render time per view. Use `blood bench` where it fits.

## 5. Publication-ready repository

- `README.md` in English (a short 中文 section is welcome): what it is, relation and credit to fursonek/smooth (link, commit, version 0.4.0), that it was analysed with REA (morluto/rea), architecture, build/run/test, CLI usage, benchmarks, parity table, known platform gaps, license.
- `LICENSE`: **GPL-3.0-only** (already present). Smooth as a whole is GPL-3.0-only (`motion`, `shapes`, `compose` are additionally MIT/Apache-2.0). Because this implementation is written with the GPL source available, keep GPL-3.0-only. Keep copyright/attribution notices for any adapted material.
- `.gitignore` present. Do not commit build outputs, `.blood/`, binaries, or `CAPY_BRIEF.md` if you prefer it out of the public repo (move it to `docs/internal/` only if asked; otherwise leave it).
- Do not copy reference images or film assets into the repo unless their license allows it; prefer renders produced by our own binary.
- Final verification, paste outputs into `docs/VERIFICATION.md`:
  ```bash
  blood check && blood lint && blood test && blood build <cli-entry>
  ```
  plus the benchmark script and a `git status` showing a clean tree.
- Clean git history, ready for a later GitHub push. Do not push.

## 6. Report back

Summarise: REA commands run and evidence files, packages built, parity achieved vs checklist, test counts, benchmark numbers, anything unverified or platform-limited, and the commit list.
