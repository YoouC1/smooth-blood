# REA analysis of fursonek/smooth

Reference: [fursonek/smooth](https://github.com/fursonek/smooth) at commit
`bb7839b2af36fa1b388bcac12f394ab8915d536e` (Smooth 0.4.0), read-only checkout at
`/workspace/smooth-ref`. This document is the evidence-backed inventory that the Blood
re-implementation in this repository is measured against.

## 1. REA evidence used

Tool: REA (`morluto/rea`, `rea-agents` 7.2.0, MIT), CLI at `/home/box/.local/bin/rea`.
Each command was run from `/workspace/smooth-blood` against the absolute reference path.

| Command | Output | Key evidence |
|---|---|---|
| `rea --version` | `7.2.0` | integration confirmed |
| `rea import-reference-source /workspace/smooth-ref --detail summary --outline-depth 3 --json` | `docs/rea/smooth-source-summary.json` | schema `HistoricalSourceSummary`, reproduces the seeded file byte-for-byte |
| `rea import-reference-source /workspace/smooth-ref --json` | `docs/rea/smooth-source-full.json` | schema `HistoricalSourceGraph`, reproduces the seeded file byte-for-byte |
| `rea import-reference-source /workspace/smooth-ref --format md` | `docs/rea/smooth-source-full.md` | Markdown rendering of the same graph |

Evidence identifiers (identical in both JSON files):

- `manifest_id`: `hsm_1973c1f197f4e2d4701b25160865b20af2e1389ad3ee108c1e306976f501c0a1`
- `graph_sha256`: `dfcb893f3b8a15ac689160da4607c984e8dcd964144f807d7bf278eafbae774d`
- `root_sha256`: `99613422e0eda7a046985b11eeb1accfc6e93410b33235196c503aaada6b0e08`
- VCS: git, head `bb7839b2af36fa1b388bcac12f394ab8915d536e`, clean (`dirty: null`)
- Inventory: 162 entries, 138 files, 24 directories, 0 parse failures, 1 exclusion (`.git`)
- Languages: HTML, Markdown, Python, Rust, Shell, TOML, Text, YAML
- Manifests (8): root `Cargo.toml`, `Cargo.lock`, and one `Cargo.toml` per crate
  (`compose`, `core`, `motion`, `platform`, `shapes`, `shell`)

`.mcp.json` declares the same tool as a stdio MCP server
(`/home/box/.local/bin/rea --mcp`, 288 tools); the CLI was used because each invocation
runs exactly one command. The REA skill at
`.agents/skills/reverse-engineer-anything/SKILL.md` and its
`references/evidence-workflows.md` were read first. Its guidance for source trees is
`import-reference-source`: `rea analyze` routes a directory to the JavaScript analyzer
(it only sees `film/win/w.html`) and is not meaningful for a Rust workspace.

## 2. Module map of the six crates

The workspace declares Rust edition 2024, MSRV 1.90, version 0.4.0, license GPL-3.0-only;
`motion`, `shapes` and `compose` additionally ship MIT/Apache-2.0 licence files.

| Crate | Licence | Responsibility | Source files |
|---|---|---|---|
| `motion` | MIT/Apache-2.0 | Interruptible mass-1 springs (`Spring` with `omega`/`zeta`, closed-form `sample`, `settle`, `overshoot`), `Animated` (keeps position and velocity across retargets), and `Motion` tokens (`Style::Springy/Calm`, `Speed::Relaxed/Normal/Snappy`, `reduced`, named springs: panel, retreat, follow, emerge, sink, bounce, swing, feedback; durations: content_in/out, popover, wave, hop, bloom, flight). | `src/lib.rs` (291 lines) |
| `shapes` | MIT/Apache-2.0 | `Color` (rgb, mix, luminance, contrast, HSL round-trip, hex, parse), wallpaper `accent` histogram (36 hue bins, saturation/lightness weighting), `vivid` clamp, `Palette` (dark/light glass palette from accent and strength), `Rect` (right/bottom/cx/cy/contains/inset/offset/scale/cut_*/columns/center). | `color.rs`, `geom.rs`, `lib.rs` |
| `compose` | MIT/Apache-2.0 | Windows compositor layer: `glass` (backdrop/tint/rim/shadow tied to one 5-number property set), `gfx` (Direct2D WARP device), `painter` (rects, text, curves, bitmaps), `parts` (buttons, sliders, rings, switches), `play` (carriers, held items, touch, flying), `thumbs` (live thumbnails), `effect`. | 8 files (~1.6k lines) |
| `core` | GPL-3.0-only | Everything decided without Windows: `agents` (T3 Code phases), `calc` (expression parser), `codes` (one-time codes), `config` (TOML settings), `date` (civil dates, formatting), `edit` (single-line text box), `feeds` (Open-Meteo, GitHub contributions, Valve VDF), `i18n` (English source keys + Polish `pl.txt`, 484 entries), `ics` (iCalendar with RRULE), `layout` (centred row, grow, fit_apps, drop_index, land), `quickadd` (natural-language events and durations), `release` (GitHub release reader, update memory), `removal` (uninstall matching), `search` (folding, fuzzy score, shortcuts, URLs), `stash` (clipboard history), `store` (atomic JSON files, UTF-16/BOM tolerant reads, kept timer, screen time), `tasks` (bar app arrangement), `toast` (notification XML face), `usage` (Claude/Codex/T3/own AI plan limits). | 20 files + `pl.txt` (3.8k lines) |
| `platform` | GPL-3.0-only | Windows integration: `apps`, `agents`, `audio`, `clipboard`, `files`, `image`, `keys` (low-level hook state machine), `media`, `net`, `notify`, `power`, `privacy`, `sqlite`, `stats`, `taskbar`, `tray`, `util`, `wallpaper`, `web`, `wins`. | 20 files |
| `shell` | GPL-3.0-only | Product: `state.rs` (State, Pill, Act, What, pages), `views/` (bar, clips, home, menu, quick, settings, start, switcher, update, welcome, widgets), `input.rs` (key state machine), `overlay.rs` (Side hiding, panels), `render.rs` (headless PNG views + layers), `search.rs`, `uia.rs`, `install.rs`, `guard.rs`, `update.rs`, `win.rs`, `surface.rs`, `app.rs`, `acts.rs`, `jobs.rs`, `clips.rs`, `drop.rs`, `take.rs`, `pick.rs`, `icons.rs`, `layout.rs`, `ui.rs`. | 36 files (~12k lines) |

## 3. Feature inventory

- **Bar islands**: status (weather/volume/clock), pill, apps, memory, cpu, disk, network,
  AI limits, GitHub contributions, screen time, wallpaper. Dockable at bottom or top,
  centred row, per-screen, auto-hide (never / covered / always), magnify, labels, custom
  order, hidden apps, pins, icon overrides, start pins.
- **Pill → home panel**: now-playing music with live wave and seeking, timer/focus,
  next calendar event, notification toast, volume/mic/camera indicator, login code;
  click grows into the home panel with media, timer, stash, to-do, notifications,
  calendar (month view), notes.
- **Clipboard (Win+V)**: stash of texts, links, colours, files, images, screenshots with
  search, sort filters (all/pictures/texts/files), pinning, drag-out, screenshot flight and
  paint-over detection; capacity limits 60 pictures / 150 others, 400 MB / 1.5 MB.
- **Screenshots**: arrival in the pill, auto-dismiss, drag to apps/folders, closer look.
- **Start and search**: apps, Steam games, settings, files, calculator sums, keyword
  commands (`timer 10`, `yt …`, `gh …`, `wiki`, `maps`, `so`, `crates`), URLs, web engine
  choice (Google/DuckDuckGo/Bing/Brave), pins, app context menu (admin run, file location,
  uninstall, Store settings), keyboard navigation.
- **Alt+Tab switcher**: live windows, type-to-filter, number jump, Delete closes,
  wide layout.
- **Quick settings**: Wi-Fi, Bluetooth, sound output, per-app volume, brightness
  (external too), power mode, colour picker, night light, notification-area icons.
- **AI plan limits**: Claude Code status line, Codex sessions, T3 Code cache files,
  custom JSON file / HTTPS sources; merge newest per account; seats on bar/panel/hidden;
  main number (fullest/session/week); left/used; detail rings/numbers/names; warning ring;
  reset countdown and run-out prediction.
- **T3 Code agents**: phase from T3's database (question, approval, working, done, failed),
  child threads bubble needs up to the top-level thread, "news" diffing, Off/Needed/All.
- **Settings**: general, look (theme, glass, tint, accent, font, motion style/speed,
  marquee, album colour), bar, home, weather (town, units), search, alerts, games, feeds,
  AI, about/updates, install/uninstall.
- **i18n**: English source strings and Polish translations; Polish plural rules; date and
  month names; `Lang::Auto/En/Pl`.
- **Themes**: dark/light/auto, glass live/wallpaper/solid, accent from wallpaper (or
  manual hex), palette with readability guarantees.
- **Auto-hide** (`Side`: Here / Pill / Panel / Gone), 30 ms reveal, 80-unit leave, 2 px
  edge thread, full-screen video/game exclusion.
- **Updates**: GitHub release check (40 s after start, every 6 h), notes rendering,
  downloadable `smooth.exe` with SHA-256 check, handover flow, update memory
  (`ran`/`told`/`failed`).
- **Install/uninstall** and **`--try` / `--restore` / `--guard` / `--watch` / `--handover`**.
- **Accessibility**: names and values for screen readers, keyboard control everywhere,
  reduced motion.

## 4. Behavioural rules from DESIGN.md

1. **The taskbar can always be brought back.** State is written before hiding; a detached
   guard process restores it; `--restore` is the last resort.
2. **Nothing runs when nothing happens.** Sleep in the message loop, no frames, poll only
   what is on screen. Idle CPU is 0.4–0.9 % of one core.
3. **What moves is moved by the compositor.** Springs run on the compositor; the program
   only sets targets, and exact spring models let an interrupted animation continue with
   the same position and velocity.
4. **What can be decided without Windows is decided in `core`** and has tests.
5. **No guest code in other programs.** No injection, no hooks in other processes, no
   changed system files.

Other documented invariants: property sets tie glass parts to five numbers; a view is a
function that draws and records hit regions in one pass; messages set topic bits and only
interested surfaces repaint; slow work lives on other threads and answers with messages;
atomic writes (temp + fsync + rename) for every data file; a broken config is preserved as
`config.broken.toml`; reduced-motion jumps without animation.

## 5. CLI surface

| Flag | Behaviour |
|---|---|
| (nothing) | start, or open settings of a running copy |
| `--try` | start beside the taskbar, hide nothing, take no keys |
| `--quit` | end the running copy |
| `--restore` | bring the Windows taskbar back |
| `--install`, `--uninstall` | copy to programs with a shortcut / remove it |
| `--render <view> out.png [light] [pl] [scale=…] [wall=…] [accent=…]` | paint one view headlessly with demo data |
| `--render layers <folder> <view>…` | split views into layers + `layers.json` |
| `--guard [pid]`, `--watch [pid]` | detached guard process |
| `--handover <pid> <new> <args…>` | swap binary and roll back if the new one fails |
| `--claude-statusline` | print Claude Code status line JSON as plan limits |
| `--version` | `Smooth <semver>` |
| `--help`, `-h`, `/?` | help text |

Environment: `SMOOTH_HOME` (data folder), `SMOOTH_SCREEN` (bitmask/list of monitors),
`SMOOTH_TEST` (no focus, no clipboard).

Render views: `bar`, `home`, `month`, `notes`, `start`, `search`, `code`, `update`,
`updating`, `updated`, `stuck`, `clips`, `clips-pictures`, `clips-search`, `clips-empty`,
`shot`, `pill-shot`, `about`, `newer`, `switcher`, `windows`, `carried`, `quick`, `wifi`,
`bluetooth`, `sound`, `power`, `weather`, `menu`, `menu-start`, `menu-uninstall`, `tip`,
`welcome0..2`, `settings-<page>`, `widget-<island>`, `pill-<mode>` (`music`, `toast`,
`agent`, `agents`, `code`, `volume`, `timer`, `next`). Layer views accept values such as
`pill-volume:0.4`, `pill-timer:30`, `search:timer 10`.

## 6. Data files and formats

Folder `%LOCALAPPDATA%\Smooth` (or `SMOOTH_HOME`):

- `config.toml` — kebab-case enum values, optional sections with per-key fallback;
  defaults: bar bottom, order `[disk, memory, cpu, status, pill, apps, ai]`, tint 0.62,
  hide never, alerts 6 s, AI count left / detail rings / agents off, etc.
- `todos.json` — array of `{ text, done, day }`; `events.json` — array of
  `{ title, start }`; `stash.json` — `{ items: [{ id, at, pinned, kind, picture? }], next }`
  where `kind` is `Text`, `Files`, `Image`, `Code`; `screen.json` — screen-time map.
- `timer.json`, `update.json`, `claude.json`, `taskbar.txt`, `crash.txt`; `.bad` copies of
  unreadable JSON; `.broken.toml` copy of an unparseable config.

Parsers and formats:

- **calc**: `+ - * / ^ %`, parentheses, implicit multiplication `2(3)`, unary minus,
  functions `sqrt sin cos tan ln log abs round`, constants `pi e`, `× ÷ , of z` aliases,
  depth limit 64, bare numbers rejected.
- **quickadd**: English/Polish day words, weekday names (next occurrence, today→+7),
  times (`15:30`, `12.00`, `3pm`, `3 pm`, `at 3 pm`), joiner removal (`at/on/o/w/we/na/@`);
  durations (`25`→minutes, `10m`, `1h 30m`, `90s`, `1:30`, `5 min`, Polish units).
- **ics**: line unfolding, CRLF, VEVENT nesting, SUMMARY/LOCATION/DTSTART/DTEND/RRULE/
  EXDATE/RECURRENCE-ID/UID/STATUS, escapes, UTC `Z` via `to_local`, all-day stamps,
  RRULE DAILY/WEEKLY (+BYDAY interval, negative days)/MONTHLY (day-of-month and
  ordinal BYDAY)/YEARLY, COUNT/UNTIL/INTERVAL, 73 000-iteration bound.
- **feeds**: Open-Meteo geocoding `towns`, weather `weather` (current/hourly/daily, sky
  codes), GitHub contributions HTML (tool-tip counts and `td` levels), Valve VDF lines.
- **usage**: Claude status-line JSON (`rate_limits.five_hour/seven_day`), Codex JSONL
  last `rate_limits` line (primary/secondary, `resets_at`/`resets_in_seconds`), T3 Code
  provider JSON (`usageLimits`, `check(DATE)`, `resetCredits`), custom JSON (single,
  array, `{accounts}`) — percentages, reset moments (epoch, milliseconds, ISO-8601 with
  zone), window lengths; turn/current/gone/runs_out computations; merge; seats.
- **agents**: T3 rows → phases; background task JSON; parent chain bubbling; news diff.
- **search**: character folding (Polish diacritics), word score tiers (exact 1000,
  prefix 800, boundary 600, substring 300−i, length penalty), initials (500), subsequence
  with gap budget (200−15·gaps), length penalty −len/4; shortcuts and URL detection.
- **release**: latest GitHub release JSON validation (draft/prerelease, asset name,
  digest `sha256:`, size 1..=64 MiB, URL prefixes), Markdown notes to Head/Item/Text,
  update memory `begin`/`tell`.
- **codes**: keyword hints in several languages, token plausibility, split 3+3 codes,
  money/date/URL rejection, closest to hint preference.
- **toast**: XML `<image>` attribute parsing with entities, `file:` URI decoding,
  Windows path normalisation.
- **removal**: entry name normalisation, shared-folder detection, uninstaller command
  splitting with EXE extension preference, MSI `/I`→`/X`, scoring (name 1000, icon 500,
  place 200+len, home 200) with ties rejected.
- **edit**: character-indexed single-line `TextBox` with selection, word moves, control
  character cleanup, 2000-character cap.
- **layout**: centred `row`, `grow` with hold point and margins, `fit_apps`, `drop_index`,
  `move_item`, `land` on a work area.
- **stash**: dedupe-move-to-top, separate picture/other capacities and byte budgets,
  pinned exempt, search over folded text + type keywords, picture/screenshot helpers.
- **config**: TOML section-per-section recovery, key-by-key salvage, repair rules
  (dedupe/ensure pill/status/apps, clamp tint 0.3–0.95, valid accent, seconds 2–60,
  focus_minutes 1–240).

## 7. Existing tests in the reference

119 `#[test]` functions: motion 6, shapes 3, compose 0, core 76, platform 18, shell 16,
plus `crates/core/tests/garbage.rs` with 5 fuzz-like test functions (calendars,
network_answers, releases, plan_limits, typed_text) that damage seeds 4000 times each
with a deterministic xorshift dice and assert no panic. Coverage highlights:

- motion: overshoot/settle, velocity derivative, interruption continuity, reduced motion,
  wave timing, calm style.
- shapes: HSL round trip, accent selection on synthetic images, contrast on all hues.
- core: calc precedence/functions/garbage, date round trips and formats, quickadd
  English/Polish, search ranking/URLs/shortcuts, config round trip/recovery/clamping,
  edit Polish typing/selections, feeds towns/weather/contributions/VDF, i18n plurals and
  dates, ics folding/weekly/rules/garbage, layout landing/row/grow/fit/drop, release
  validation/notes/memory, removal matching/splitting/MSI, stash capacity/search/kinds/
  screenshots, store timer/broken file/UTF encodings/screen time, tasks arrangement/app
  matching, toast face parsing, usage all four sources and computations, agents phases/
  bubbling/news.
- platform/shell: key state machine (key by key), guard, input, install, update, state
  (outside the OS-free layer).

## 8. Portability split

**OS-free (portable, full-parity target in Blood):** all of `motion`, `shapes`, `core`
(every module listed above), and the pure parts of `shell` (`state` pill/toast logic,
`overlay::Side` visibility rule, `render` view layout, `search` orchestration, demo data
for views, key binding tables).

**Windows-only (must be listed honestly as platform gaps on Linux):** DirectComposition
glass/backdrop blur, Direct2D WARP painting and text, live window thumbnails, low-level
keyboard hook, taskbar replacement and app-bar reservation (`SHAppBarMessage`), window
enumerator and move/resize (`wins`), notification-area icon proxy (`Shell_TrayWnd`),
`wpndatabase.db` face lookup, Core Audio/media session/volume per app, Wi-Fi/Bluetooth/
brightness/power mode/night light, tray icons, update handover of a running exe, Windows
installer/uninstaller registry, SQLite reads of T3 Code's database through the system
provider, clipboard formats and screenshot helpers, `IShellItemImageFactory` icon
extraction.

**Chosen Linux/Blood target:**

- A **headless software renderer** written in Blood that paints every `--render` view
  into a real PNG (RGBA) — a made-from-scratch rasterizer (rounded rects, gradients,
  glass tint, a compact built-in 5×7 bitmap font, simple icon glyphs) with a
  deterministic output so that renders can be hashed in tests. This preserves the product
  behaviour a user sees without needing Windows.
- A **Linux desktop window path** with `pkg/ui` where feasible, exercised under
  `xvfb-run`, giving the live bar/pill window on Linux; Windows-only integrations remain
  gaps with documented closest Linux behaviour (data-folder env vars, config files,
  `--render`, `--version`, `--help`, `--claude-statusline`, `--guard`-like supervision
  documented as not applicable).
- All OS-free logic is ported 1:1 with the same names, aliases and edge cases, and is
  covered by unit tests plus property/fuzz tests mirroring `garbage.rs`.

## 9. Parity checklist

| Feature | Reference location | Blood package/module | Proving test |
|---|---|---|---|
| Springs, motion tokens | `crates/motion/src/lib.rs` | `smooth-motion` → `motion` | overshoot/velocity/interrupt/reduced/calm |
| Colours, accent, palette, rect | `crates/shapes/src/*` | `smooth-shapes` → `color`, `geom`, `palette` | hsl round trip, accent, contrast, rect cuts |
| Calculator | `core/src/calc.rs` | `smooth-core` → `calc` | `calc_tests.blood` incl. garbage |
| Civil dates & formats | `core/src/date.rs` | `smooth-core` → `date` | `date_tests.blood` |
| Quick add & durations | `core/src/quickadd.rs` | `smooth-core` → `quickadd` | `quickadd_tests.blood` |
| Search ranking/shortcuts | `core/src/search.rs` | `smooth-core` → `search` | `search_tests.blood` |
| One-time codes | `core/src/codes.rs` | `smooth-core` → `codes` | `codes_tests.blood` |
| Text box | `core/src/edit.rs` | `smooth-core` → `edit` | `edit_tests.blood` |
| i18n en/pl | `core/src/i18n.rs`, `pl.txt` | `smooth-core` → `i18n`, `pl` | `i18n_tests.blood` |
| Config TOML | `core/src/config.rs` | `smooth-core` → `config` | `config_tests.blood` round trip/recovery/clamp |
| Store atomic JSON | `core/src/store.rs` | `smooth-core` → `store` | `store_tests.blood` |
| Stash | `core/src/stash.rs` | `smooth-core` → `stash` | `stash_tests.blood` |
| Layout algorithms | `core/src/layout.rs` | `smooth-core` → `layout` | `layout_tests.blood` |
| Feeds parsers | `core/src/feeds.rs` | `smooth-core` → `feeds` | `feeds_tests.blood` |
| ICS parser/RRULE | `core/src/ics.rs` | `smooth-core` → `ics` | `ics_tests.blood` |
| Release & update memory | `core/src/release.rs` | `smooth-core` → `release` | `release_tests.blood` |
| Uninstall matching | `core/src/removal.rs` | `smooth-core` → `removal` | `removal_tests.blood` |
| Tasks arrangement | `core/src/tasks.rs` | `smooth-core` → `tasks` | `tasks_tests.blood` |
| Toast face XML | `core/src/toast.rs` | `smooth-core` → `toast` | `toast_tests.blood` |
| AI plan limits | `core/src/usage.rs` | `smooth-core` → `usage` | `usage_tests.blood` |
| T3 agents phases | `core/src/agents.rs` | `smooth-core` → `agents` | `agents_tests.blood` |
| Garbage fuzz | `core/tests/garbage.rs` | `smooth-core` tests | `garbage_tests.blood`, `blood test --seeds` |
| Shell state (pill, toast) | `shell/src/state.rs` | `smooth-shell` → `state` | `state_tests.blood` |
| Side visibility rule | `shell/src/overlay.rs` | `smooth-shell` → `side` | `side_tests.blood` |
| Bar/panel view model | `shell/src/views/*` | `smooth-shell` → `views/*` | render tests |
| Headless render PNG | `shell/src/render.rs` | `smooth-render`, `smooth-cli` | PNG signature, dimensions, deterministic hash |
| Render layers | `shell/src/render.rs` | `smooth-render` → `layers` | `layers.json` test |
| CLI flags | `shell/src/main.rs` | `smooth-cli` | integration tests (`--version`, `--help`, `--render`, unknown option) |
| Linux live window | `shell` + `platform` | `smooth-shell` → `ui` (pkg/ui) | `xvfb-run` smoke (documented if skipped) |
| Windows-only integrations | `crates/platform/*`, `shell` Win32 | not ported — README platform gaps | documented |

## 10. Performance targets (from the reference README, measured on Windows)

| Metric | Smooth 0.4.0 on Windows 11 (Ryzen 7 9800X3D) |
|---|---|
| Program file | 3.1 MB, single file |
| Start to bar painted | 120–150 ms |
| Private memory, one 1080p screen | 25 MB (36 MB after Start opened apps) |
| Private memory, three screens | 37 MB |
| Idle CPU | 0.4–0.9 % of one core (memory, CPU and disk islands on) |
| Guard process | under 1 MB |

These are comparison points only: they were measured on a Windows desktop with the
compositor and WARP. Blood measurements on Linux are recorded separately in
`benchmarks/RESULTS.md` (startup/`--version` latency, binary size, peak RSS, parser
throughput, render time per view) and are not directly comparable.
