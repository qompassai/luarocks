# diver-project

Diver project.phorge.* project catalogue, manifest, panel, wizard and handoff tooling.

Part of [qompassai/luarocks](https://github.com/qompassai/luarocks) — the
standalone LuaRocks distribution of the [diver](https://github.com/qompassai/diver)
Neovim config's library modules. Module names are identical to the config's,
and the files are byte-identical to the config sources (live config at the
Diver consolidation landing, 2026-12-31).

- Modules: 15
- Lines: 7312
- Depends on: diver-research, diver-security

## Install

From a clone of the repo (native LuaRocks, no plugin manager):

```sh
cd project
luarocks --lua-version=5.1 --tree ~/.local/share/diver/luarocks \
    make diver-project-0.1.1-1.rockspec
```

Install dependency rocks first (see the repo README for the full order).
Then add the tree to Neovim's package path — see the repo README's
bootstrap snippet.

## Modules

- `project.phorge`
- `project.phorge.assists`
- `project.phorge.axes`
- `project.phorge.catalogue`
- `project.phorge.favorites`
- `project.phorge.generate`
- `project.phorge.handoff`
- `project.phorge.loader`
- `project.phorge.manifest`
- `project.phorge.metadata`
- `project.phorge.panel`
- `project.phorge.phlow`
- `project.phorge.render`
- `project.phorge.wizard`
- `project.phorge.writing`

## Tests

All ten dedicated specs ship: `tests/busted/unit/project_phorge_*_spec.lua` (catalogue, favorites, handoff, manifest, official, panel, phlow, render, wizard, writing), with `tests/busted/helpers/` and the group's `.busted`.

## Bundled assets

`lua/project/phorge/assets/*.png` (47 files) and the paired `lua/project/phorge/assets/*.art.txt` (47 files) ship in the source tree: the wizard resolves representational art relative to the module at runtime (the `.art.txt` cell art is what `wizard.load_art` reads; the PNG is the full-size card; same bundled-asset precedent as diver-security's Ghidra export script). The specs' fixture `tests/fixtures/phorge/official_registry_search.json` ships too.
