# diver-launcher

Diver launcher.* live-filtering application launcher: JSON registry, fuzzy menu, platform-aware argv launch.

Part of [qompassai/luarocks](https://github.com/qompassai/luarocks) — the
standalone LuaRocks distribution of the [diver](https://github.com/qompassai/diver)
Neovim config's library modules. Module names are identical to the config's,
and the files are byte-identical to the config sources (live config at the
Diver consolidation landing, 2026-12-31).

- Modules: 3
- Lines: 945
- Depends on: diver-config, diver-utils

## Install

From a clone of the repo (native LuaRocks, no plugin manager):

```sh
cd launcher
luarocks --lua-version=5.1 --tree ~/.local/share/diver/luarocks \
    make diver-launcher-0.1.0-1.rockspec
```

Install dependency rocks first (see the repo README for the full order).
Then add the tree to Neovim's package path — see the repo README's
bootstrap snippet.

## Modules

- `launcher`
- `launcher.menu`
- `launcher.registry`

## Tests

All five dedicated specs ship: `tests/busted/unit/launcher_*_spec.lua` (registry, registry reload, fuzzy ranking, launch resolution, float lifecycle), with `tests/busted/helpers/` and the group's `.busted`. The shipped `launcher_lifecycle_spec.lua` omits the live spec's trailing genmap re-home block: it reads config sources (`lua/config/mappings/genmap.lua`, `lua/config/ui/render.lua`) that are never rocked — a full-config test by construction. The live spec is untouched in the config.
