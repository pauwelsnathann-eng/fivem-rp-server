fx_version 'cerulean'
game 'gta5'

author 'FiveM RP Server'
description 'Money system for FiveM RP'
version '1.0.0'

server_scripts {
    '@mysql-async/lib/MySQL.lua',
    'server.lua'
}

client_scripts {
    'client.lua'
}

dependencies {
    '/server:5181',
    'mysql-async',
    'auth',
    'character'
}