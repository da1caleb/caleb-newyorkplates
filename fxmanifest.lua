fx_version 'cerulean'
lua54 'yes'
game 'gta5'

author 'da1caleb'
description 'New York Plates '
version '1.0.0'

shared_scripts {
    '@es_extended/imports.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

files {
    'stream/*'
}

dependencies {
    'es_extended',
    'oxmysql'
}