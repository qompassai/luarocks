# CLAUDE.md — luarocks

Read `AGENTS.md` first: it is the primary instruction file for
this repo. Do not assume another instruction file was auto-loaded.
If anything here conflicts with `AGENTS.md`, surface the conflict
instead of silently weakening the repo rules in `AGENTS.md`.

## Claude Code notes

- Repo shape, from its own README: standalone LuaRocks
  distributions of the diver Neovim config's library modules,
  grouped into ten `diver-*` rocks (utils, config, dap, games,
  lintfmt, research, security, comms, ai, dev) installed in the
  README's dependency order, native LuaRocks only, into a Lua 5.1
  tree. This repo is a distribution, not a cut-over: the diver
  config is the source of truth and is not modified by work here.
- Skills discovery: `.claude/skills/` is the Claude Code skills
  slot; no skills directory was in evidence at authoring time, so
  check for one before relying on it.
- Memory: current-work notes live at `.ai/memory/current.md`. It
  records the standing rules that module names are preserved
  exactly, shipped `.lua` files stay byte-identical to the config
  sources (deviations listed in the root README), and no pushes
  without explicit direction.
- Verification in evidence: the memory records the standalone
  gate — every rock installed into a fresh scratch tree with only
  its declared deps, every module required in bare Neovim
  (`-u NONE`). The flake provides lua5_4 and luarocks via
  `nix develop`.
