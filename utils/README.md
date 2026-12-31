# diver-utils

Diver foundations: shared utility library (utils.* incl. completion, options and the platform helper), tools.*, perf.*.

Part of [qompassai/luarocks](https://github.com/qompassai/luarocks) — the
standalone LuaRocks distribution of the [diver](https://github.com/qompassai/diver)
Neovim config's library modules. Module names are identical to the config's,
and the files are byte-identical to the config sources (live config at the
Diver consolidation landing, 2026-12-31).

- Modules: 37
- Lines: 11287
- Depends on: coxpcall (external)

## Install

From a clone of the repo (native LuaRocks, no plugin manager):

```sh
cd utils
luarocks --lua-version=5.1 --tree ~/.local/share/diver/luarocks \
    make diver-utils-0.2.0-1.rockspec
```

Install dependency rocks first (see the repo README for the full order).
Then add the tree to Neovim's package path — see the repo README's
bootstrap snippet.

## Modules

- `config.core.parser`
- `perf`
- `perf.autocmd_cost`
- `perf.event_loop_lag`
- `tools`
- `tools.video`
- `utils`
- `utils.autopairs`
- `utils.calendar`
- `utils.completion`
- `utils.completion.cache`
- `utils.completion.context`
- `utils.completion.limits`
- `utils.completion.matcher`
- `utils.completion.sources.lsp`
- `utils.ddx`
- `utils.encoder`
- `utils.gated_commands`
- `utils.git`
- `utils.hledger`
- `utils.json`
- `utils.notify`
- `utils.options`
- `utils.options.buffer`
- `utils.options.global`
- `utils.options.globals`
- `utils.options.window`
- `utils.outline`
- `utils.platform`
- `utils.rpc`
- `utils.shell`
- `utils.snippets`
- `utils.sync`
- `utils.table_toggle`
- `utils.tmux`
- `utils.toolmgr`
- `utils.yankring`

## Tests

`tests/busted/unit/utils_platform_spec.lua` (the platform helper) and `tests/busted/unit/table_toggle_spec.lua` run under busted with the group's `.busted` + `tests/busted/helpers/`. The 0.1.0 plain test for `research.docs` is retired: that module moved to `dev.docs.header` in the config and its test now ships with diver-dev.
