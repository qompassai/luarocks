# diver-dap

Diver DAP suite: dap.* session engine, adapters, store, lifecycle and integrations (Moonwalk, phlow).

Part of [qompassai/luarocks](https://github.com/qompassai/luarocks) — the
standalone LuaRocks distribution of the [diver](https://github.com/qompassai/diver)
Neovim config's library modules. Module names are identical to the config's,
and the files are byte-identical to the config sources (live config at the
Diver consolidation landing, 2026-12-31).

- Modules: 34
- Lines: 19578
- Depends on: (none)

## Install

From a clone of the repo (native LuaRocks, no plugin manager):

```sh
cd dap
luarocks --lua-version=5.1 --tree ~/.local/share/diver/luarocks \
    make diver-dap-0.2.0-1.rockspec
```

Install dependency rocks first (see the repo README for the full order).
Then add the tree to Neovim's package path — see the repo README's
bootstrap snippet.

## Modules

- `dap`
- `dap._cmds`
- `dap.adapters.moonwalk`
- `dap.async`
- `dap.backend`
- `dap.breakpoints`
- `dap.cortex-debug`
- `dap.dap`
- `dap.entity`
- `dap.ext.autocompl`
- `dap.ext.vscode`
- `dap.firefox`
- `dap.gdb`
- `dap.integrations.moonwalk`
- `dap.integrations.phlow`
- `dap.lifecycle`
- `dap.lldb`
- `dap.lldb-dap`
- `dap.log`
- `dap.probe-rs`
- `dap.progress`
- `dap.registry`
- `dap.registry.discovery`
- `dap.repl`
- `dap.rpc`
- `dap.session`
- `dap.store`
- `dap.store.common`
- `dap.store.postgresql`
- `dap.store.schema`
- `dap.store.sqlite`
- `dap.ui`
- `dap.ui.widgets`
- `dap.utils`

## Tests

`tests/lua/dap_ansible_role_breakpoints.lua` (47/47) and
`tests/lua/dap_ruby_rdbg.lua` (41/41) — plain-Lua harnesses (vim stub):
run from the rock root with `lua5.1 tests/lua/<file>`. They sit under
`tests/lua/` because their root locator requires that layout.
