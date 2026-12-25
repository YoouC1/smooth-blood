# AGENTS.md — smooth-blood

This project re-implements [fursonek/smooth](https://github.com/fursonek/smooth) (a Windows 11 shell: glass bar, pill/home panel, Start/search, Alt+Tab switcher, clipboard, written in Rust) in **Blood 0.0.21**.

Read `CAPY_BRIEF.md` first and follow it in order.

## REA integration (morluto/rea, rea-agents 7.2.0, MIT)

- CLI: `rea` (`/home/box/.local/bin/rea`, `rea --version` → 7.2.0). Run it from this project directory with **absolute** target paths.
- MCP server (stdio): `/home/box/.local/bin/rea --mcp` — declared in `.mcp.json`. Use it if your client loads project MCP servers; otherwise use the CLI. Each CLI invocation runs one command.
- Skill: `.agents/skills/reverse-engineer-anything/SKILL.md` (plus `references/`). Read it before analysing.
- Reference checkout (read-only, never modify): `/workspace/smooth-ref` at commit `bb7839b2af36fa1b388bcac12f394ab8915d536e` (Smooth 0.4.0).
- REA source checkout for docs: `/workspace/rea`.
- For a source tree, the REA entry point is `rea import-reference-source <root>` (historical source graph: inventory, hashes, languages, manifests, VCS head). `rea analyze` routes a directory to the JavaScript analyzer and is **not** useful for this Rust tree.
- Seed outputs already produced: `docs/rea/smooth-source-summary.json`, `docs/rea/smooth-source-full.json`.

## Blood

- Compiler: `/home/box/.blood/bin/blood` (0.0.21). Clang 19 and lld are installed.
- Blood skill: `/home/box/.blood/default/share/skill/SKILL.md`; guides: `blood guide list`.
- Gates: `blood check`, `blood lint`, `blood test`, `blood build` must finish with zero errors and zero warnings.

## Rules

- Do not start, configure or use `mihomo` or any proxy.
- Do not push to GitHub (the GitHub CLI is not logged in). Leave clean local commits.
- License: GPL-3.0-only (see `LICENSE`), because Smooth as a whole is GPL-3.0-only.
