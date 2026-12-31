# diver-dev

Diver dev.* BSP servers, SCIP indexers (incl. per-language leaves mapped in place), browser (BiDi/CDP), apps, docs, git/jj/cargo runners.

Part of [qompassai/luarocks](https://github.com/qompassai/luarocks) — the
standalone LuaRocks distribution of the [diver](https://github.com/qompassai/diver)
Neovim config's library modules. Module names are identical to the config's,
and the files are byte-identical to the config sources (live config at the
Diver consolidation landing, 2026-12-31).

- Modules: 101
- Lines: 23830
- Depends on: diver-utils, diver-ai

## Install

From a clone of the repo (native LuaRocks, no plugin manager):

```sh
cd dev
luarocks --lua-version=5.1 --tree ~/.local/share/diver/luarocks \
    make diver-dev-0.2.0-1.rockspec
```

Install dependency rocks first (see the repo README for the full order).
Then add the tree to Neovim's package path — see the repo README's
bootstrap snippet.

## Modules

- `config.lang.c.scip`
- `config.lang.csharp.scip`
- `config.lang.dart.scip`
- `config.lang.go.scip`
- `config.lang.java.scip`
- `config.lang.latex.scip`
- `config.lang.lua.scip`
- `config.lang.nix.scip`
- `config.lang.php.scip`
- `config.lang.python.scip`
- `config.lang.ruby.scip`
- `config.lang.rust.scip`
- `config.lang.ts.scip`
- `config.lang.zig.scip`
- `dev`
- `dev.ansible`
- `dev.apps`
- `dev.apps.android`
- `dev.apps.android.actions`
- `dev.apps.android.bsp`
- `dev.apps.android.commands`
- `dev.apps.android.config`
- `dev.apps.android.devices`
- `dev.apps.android.doctor`
- `dev.apps.android.fdroid`
- `dev.apps.android.gradle`
- `dev.apps.android.matrix`
- `dev.apps.android.output`
- `dev.apps.android.recent`
- `dev.apps.android.subsystems`
- `dev.apps.android.tools`
- `dev.apps.android.ui`
- `dev.apps.android.util`
- `dev.apps.catalog`
- `dev.apps.commands`
- `dev.audio`
- `dev.book`
- `dev.bootdev`
- `dev.browser`
- `dev.browser.bidi`
- `dev.browser.bidi.actions`
- `dev.browser.bidi.browsing_context`
- `dev.browser.bidi.commands`
- `dev.browser.bidi.config`
- `dev.browser.bidi.driver`
- `dev.browser.bidi.log`
- `dev.browser.bidi.network`
- `dev.browser.bidi.script`
- `dev.browser.bidi.session`
- `dev.browser.bidi.transport`
- `dev.browser.bidi.wire`
- `dev.browser.cdp`
- `dev.browser.cdp.actions`
- `dev.browser.cdp.commands`
- `dev.browser.cdp.domains`
- `dev.browser.cdp.security`
- `dev.browser.cdp.session`
- `dev.browser.http`
- `dev.bsp`
- `dev.bsp.commands`
- `dev.bsp.servers`
- `dev.bsp.servers.bazel`
- `dev.bsp.servers.pants`
- `dev.bsp.servers.util`
- `dev.cargo`
- `dev.cmake`
- `dev.crates`
- `dev.docs`
- `dev.docs.bin.lua_introspect`
- `dev.docs.header`
- `dev.git`
- `dev.jj`
- `dev.neotest`
- `dev.refactor`
- `dev.refactor.core`
- `dev.refactor.debug`
- `dev.refactor.lsp`
- `dev.refactor.scip`
- `dev.scip`
- `dev.scip.config`
- `dev.scip.context`
- `dev.scip.health`
- `dev.scip.index`
- `dev.scip.lang`
- `dev.scip.query`
- `dev.scip.registry`
- `dev.scip.root`
- `dev.scip.state`
- `dev.scip.ui`
- `dev.scip.utils`
- `dev.test`
- `dev.test_one`
- `dev.vulkan`
- `dev.vulkan.compile`
- `dev.vulkan.init`
- `dev.vulkan.lsp`
- `dev.vulkan.preview`
- `dev.vulkan.prompts`
- `dev.vulkan.sdk`
- `dev.vulkan.spirv`
- `dev.vulkan.toolchain`

## Hosting note

This rock also hosts `ai.debugbridge.bsp` (module name unchanged): the BSP
bridge layer requires `dev.bsp` at load time, so it lives with the rock
that owns `dev.bsp`. Its consumers in `ai.debugbridge` (in `diver-ai`)
reach it lazily inside `setup()`.

## Tests

`tests/research/research_docs_make_header.lua` now ships here: it covers `dev.docs.header`, the module the config's `research.docs` became in the consolidation. Other shipped tests as in 0.1.0.
