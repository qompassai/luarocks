rockspec_format = '3.0'
package = 'diver-types'
version = '0.1.0-1'
source = {
    url = 'git+https://github.com/qompassai/luarocks.git',
    dir = 'luarocks/types',
}
description = {
    summary = 'LuaCATS annotations for the Diver Neovim config (types.*)',
    homepage = 'https://github.com/qompassai/luarocks',
    license = 'Apache-2.0',
}
dependencies = {
    'lua >= 5.1',
}
build_dependencies = {
    'luarocks-build-addon',
}
test_dependencies = {
    'busted >= 2.0',
}
build = {
    type = 'lls-addon',
    copy_directories = {
        'library',
    },
    settings = {
        ['runtime.version'] = 'LuaJIT',
    },
}
test = {
    type = 'busted',
}
