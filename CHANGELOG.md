# Changelog — qompassai/luarocks

## 2026-12-31 — diver-project 0.1.1-1 (wizard cell-art cure)

- The 47 phorge `.art.txt` wizard cell-art files now ship beside
  their 47 PNGs (`lua/project/phorge/assets/`). 0.1.0-1 staged
  only the PNGs, so the shipped wizard art check failed
  (`no art file for mark De`, project suite 226/1 at the Step 3
  blank-config gate). Module map unchanged (15 modules);
  assets are not modules. The staging rule in the Step 2
  machinery now stages both extensions and asserts the pairs
  match 1:1. 0.1.0-1 stays published and immutable.

## 2026-12-31 — Regeneration: ten rocks at 0.2.0-1, two new rocks (Step 2)

- All module maps regenerated from the consolidated config (Diver
  consolidation landing, Diver main 8681f1ac) — 1,089 modules across
  twelve rocks (incl. lintfmt's 234 config.lang format/lint registry
  slices, which its engines require at load). Ten rocks republished as 0.2.0-1 with
  `rockspec_format = '3.0'` and a busted test block; the 0.1.0-1 line
  stays published and immutable.
- New rocks: diver-project 0.1.0-1 (`project.phorge.*`, 15 modules)
  and diver-launcher 0.1.0-1 (`launcher.*`, 3 modules).
- Dependency honesty fixes: diver-research and diver-comms declare
  diver-security (the `security.rce` tie); diver-security drops its
  stale diver-config dep and now ships `security.rce` itself;
  diver-utils declares `coxpcall` (for `utils.rpc`) and gains
  `utils.platform` (the portability helper); the bibtex-tidy loser
  removed in consolidation drops out of diver-lintfmt.
- `lua/types/**` ships as an lls-addon (`types/` in this repo, hyprlua
  form), not a rock.
- The colliding `scripts/rocks/` spec set inside the config was
  retired; this repo is the single spec source of record.


## 2026-12-31 — Regeneration: ten rocks at 0.2.0-1, two new rocks (Step 2)

- All module maps regenerated from the consolidated config (Diver
  consolidation landing, Diver main 8681f1ac) — 856 modules across
  twelve rocks. Ten rocks republished as 0.2.0-1 with
  `rockspec_format = '3.0'` and a busted test block; the 0.1.0-1 line
  stays published and immutable.
- New rocks: diver-project 0.1.0-1 (`project.phorge.*`, 15 modules)
  and diver-launcher 0.1.0-1 (`launcher.*`, 3 modules).
- Dependency honesty fixes: diver-research and diver-comms declare
  diver-security (the `security.rce` tie); diver-security drops its
  stale diver-config dep and now ships `security.rce` itself;
  diver-utils declares `coxpcall` (for `utils.rpc`) and gains
  `utils.platform` (the portability helper); the bibtex-tidy loser
  removed in consolidation drops out of diver-lintfmt.
- `lua/types/**` ships as an lls-addon (`types/` in this repo, hyprlua
  form), not a rock.
- The colliding `scripts/rocks/` spec set inside the config was
  retired; this repo is the single spec source of record.


## 2026-10-09 — Initial release: ten diver-* rocks (0.1.0-1)

- Created from the `qompassai/lua-template` GitHub template (public, Apache-2.0).
- Packaged 845 of the diver Neovim config's 945 `lua/` modules as ten
  standalone LuaRocks, grouped logically: diver-utils, diver-config,
  diver-dap, diver-games, diver-lintfmt, diver-research, diver-security,
  diver-comms, diver-ai, diver-dev. Module names preserved exactly; files
  byte-identical to the config sources except two flagged deviations
  (see README).
- Every rock passed a standalone gate: installed into a fresh scratch
  LuaRocks tree with only its declared dependencies, every module required
  in bare Neovim (`-u NONE`), included tests run.
- Not rocked: LuaCATS type stubs, personal config wiring (lang settings,
  mappings, nav), the `plugin/` shim, and two standalone CLI scripts —
  rationale in the README.
