fx_version 'cerulean'
game 'gta5'

author 'Baspel (original) — QBCore conversion by UNO'
description 'DJ booth script with xSound-synced music and an ox_lib menu (QBCore)'
version '1.1.0'
repository 'https://github.com/YOUR_USERNAME/dj_baspel'

lua54 'yes'

shared_scripts {
    '@qb-core/shared.lua',
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'qb-core',
    'ox_lib',
    'xsound'
}
