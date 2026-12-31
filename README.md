<!-- qompassai/luarocks/README.md -->

# luarocks

> Standalone LuaRocks distributions of the diver Neovim config's library modules.

<a href="./LICENSE"><img src="https://img.shields.io/badge/License-Apache%202.0-blue.svg" alt="License: Apache 2.0"></a>

[diver](https://github.com/qompassai/diver) is a large Neovim configuration
whose Lua is organized as library-grade subsystems. This repo packages every
part of that config that can honestly stand alone as a **Lua rock** — grouped
logically into twelve rocks, not dozens. Module names are preserved exactly
(`utils.*`, `research.*`, `security.*`, …) and the shipped `.lua` files are
byte-identical to the config sources, with two flagged exceptions (see
[Deviations](#deviations-from-the-config-sources)).

The config itself is unchanged: this repo is a standalone distribution, not
a cut-over. Nothing here is required by diver.

## The rocks

Install in the order listed — each rock only depends on rocks above it.

| # | Rock (package) | Purpose | Modules | Lines | Depends on |
|---|---|---|---|---|---|
| 1 | `utils` (`diver-utils` 0.2.0-1) | Foundations: `utils.*` shared helpers, `tools.*`, `perf.*` | 37 | 11287 | — |
| 2 | `config` (`diver-config` 0.2.0-1) | Config library: `config.ui.*` (icons, float, render, themes) and `config.data.*` (database adapters) | 34 | 32952 | diver-utils |
| 3 | `dap` (`diver-dap` 0.2.0-1) | Debug-adapter suite: `dap.*` session engine, adapters, store, lifecycle, Moonwalk/phlow integrations | 34 | 19578 | — |
| 4 | `games` (`diver-games` 0.2.0-1) | Game-engine tooling: `games.*` for Aseprite, Blender, Godot, LÖVE, Redot, TIC-80, Unity, Unreal, Voidsprite + shared character kit | 84 | 27025 | — |
| 5 | `lintfmt` (`diver-lintfmt` 0.2.0-1) | Tool catalogs: `formatters.*` and `linters.*` engines plus a generated adapter index over `config/lang` data, one adapter per file | 557 | 66256 | diver-utils |
| 6 | `research` (`diver-research` 0.2.0-1) | Research workflow: `research.*` journals, ORCID, OpenAlex, Web of Science, Zenodo, deadlines, watchlist, templates, Zotero | 27 | 18659 | diver-utils, diver-security |
| 7 | `security` (`diver-security` 0.2.0-1) | Security toolkit: `security.*` RCE/MiTM/zombie/supply-chain guards, red/blue suites, pass, Ghidra bridge, PQC | 32 | 10684 | diver-utils |
| 8 | `comms` (`diver-comms` 0.2.0-1) | Mail tooling: `comms.*` aerc/neomutt clients, mail + MIME helpers | 7 | 3164 | diver-utils, diver-security |
| 9 | `ai` (`diver-ai` 0.2.0-1) | AI suite: `ai.*` harness, MCP, ACP, A2A, herd, rose integration, media, recon | 160 | 46105 | diver-utils, diver-security, diver-dap |
| 10 | `dev` (`diver-dev` 0.2.0-1) | Developer tooling: `dev.*` BSP servers, SCIP indexers (incl. per-language leaves mapped in place), browser (BiDi/CDP), apps, docs, git/jj/cargo runners | 99 | 23657 | diver-utils, diver-ai |
| 11 | `project` (`diver-project` 0.1.1-1) | Project tooling: `project.phorge.*` catalogue, manifest, panel, wizard and handoff | 15 | 7312 | diver-research, diver-security |
| 12 | `launcher` (`diver-launcher` 0.1.0-1) | Application launcher: `launcher.*` JSON registry, fuzzy menu, platform-aware argv launch | 3 | 945 | diver-config, diver-utils |

Three modules live in `diver-utils` rather than their namesake rock because
several rocks share them and the dependency graph must stay acyclic:
`security.rce`, `research.docs`, `config.core.parser`. Their module names
are unchanged. One more module is hosted by the rock that owns its hard
dependency: `ai.debugbridge.bsp` (which requires `dev.bsp` at load) ships
in `diver-dev`; its consumers in `ai.debugbridge` reach it lazily inside
`setup()`.

## Install

Native LuaRocks only — no plugin manager (no rocks.nvim). From a clone of
this repo, install each rock into a dedicated Lua 5.1 tree, in table order:

```sh
git clone https://github.com/qompassai/luarocks.git
cd luarocks
for rock in utils config dap games lintfmt research security comms ai dev project launcher; do
    (cd "$rock" && luarocks --lua-version=5.1 \
        --tree ~/.local/share/diver/luarocks \
        make diver-"${rock}"-*.rockspec)
done
```

(`lintfmt`'s rockspec filename is `diver-lintfmt-0.1.0-1.rockspec`; the loop
above already accounts for that since every package is `diver-<dirname>`.)

Then teach Neovim where the tree is. This is plain Lua in `init.lua`,
before anything requires the rocks — the pattern verified against the
config itself:

```lua
-- Native LuaRocks tree for the diver-* rocks (no plugin manager).
local tree = vim.fn.expand('~/.local/share/diver/luarocks')
package.path = tree .. '/share/lua/5.1/?.lua'
    .. ';' .. tree .. '/share/lua/5.1/?/init.lua'
    .. ';' .. package.path
package.cpath = tree .. '/lib/lua/5.1/?.so' .. ';' .. package.cpath
```

Each rock also carries a `README.md` with its full module list, and a
`tests/` directory where the config's own tests for those modules run
standalone (bare Neovim, `-u NONE`, only the rock tree on the path).

## What is not here, and why

1,089 of the config's 1,236 `lua/` modules are rocked (0.2.0-1 set). The rest are not
library code:

| Excluded | Count | Reason |
|---|---|---|
| `lua/types/**` | 33 | LuaCATS annotation stubs — config-internal typing, no runtime library value |
| `config.lang.*` | 29 | Per-language personal settings, entangled with formatters/linters/dap wiring |
| `config.mappings.*`, `config.nav.*`, `config.lazy`, `config.lsp`, `config` init, `config.core.*` (except `parser`) | 33 | Personal config wiring: keymaps, navigation, plugin/LSP bridges |
| `lua/plugin/**` | 2 | Filename-loaded runtime shim (Neovim `plugin/` convention) |
| `dev/docs/lua_introspect.lua`, `dev/docs/bin/lua_introspect.lua`, `ai/herd/remote_query.lua` | 3 | Standalone scripts executed as jobs / via `nvim -l` over ssh, not require-able modules (remote_query runs `main()` at load and reads its request from stdin) |

Filename-loaded runtime trees (`lsp/**`, `queries/**`, `after/**`,
`ftplugin/**`) were never candidates: Neovim finds those by filename on
the runtime path, not by `require`.

## Deviations from the config sources

Every shipped `.lua` file is byte-identical to its config source at the
0.2.0-1 regeneration — no deviations. (The two 0.1.0 deviations — a
hardcoded home path in research/openalex.lua and a doc-comment path in
games/tic80 — are cured in the config sources themselves: openalex now
routes through `utils.platform.home_join`.)
   absolute home-directory path; it now reads `~/tic80/game.lua`.

## Verification

Every rock passed a standalone gate before this repo was published: each
rock was installed into a fresh scratch LuaRocks tree with only its
declared dependencies present, then **every module in the rock was
required in bare Neovim** (`nvim -u NONE`, no config) — 845/845 across
the ten rocks — and the rock's included tests were run (research suite
208/208; harness busted suites 248 pass / 2 fail, identical to the
config's own baseline, integration 28/28; security suites 92 PASS;
bsp registry, games, and dap suites green — per-rock details in each
rock's README). A rock that only loads with the full config present
does not ship. Tests that are full-config tests by their own headers
were not shipped; each rock's README says which and why.

## License

This project is licensed under the [Apache License, Version 2.0](./LICENSE).

Copyright 2026 Qompass AI.

Vendored third-party components in this repository remain under their own licences, as noted in their respective directories.
