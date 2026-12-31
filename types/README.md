# diver-types (lls-addon)

LuaCATS type annotations for the Diver Neovim config (`types.*`,
32 files under `library/`, mirroring `lua/types/` in the config).

This is **not a rock**: per the consolidation plan it ships as an
**lls-addon in the hyprlua form** — a rockspec with
`build.type = 'lls-addon'` and `copy_directories = { 'library' }`,
so lua-language-server loads the annotations as a library. It is
staged in this repo alongside the diver-* rocks and is not part of
the LuaRocks upload batch.
