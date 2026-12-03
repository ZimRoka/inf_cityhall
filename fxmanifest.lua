fx_version 'cerulean'
game 'gta5'
author 'ZimRoka'
description 'INF City Hall - Qbox City Hall replacement'
version '0.6.0-preview'
lua54 'yes'
shared_scripts { '@inf_lib/init.lua', 'config.lua' }
client_scripts { 'client/main.lua' }
server_scripts { '@oxmysql/lib/MySQL.lua', 'server/main.lua' }
ui_page 'html/index.html'
files { 'html/index.html', 'html/style.css', 'html/app.js' }
dependencies { 'qbx_core', 'qbx_idcard', 'oxmysql', 'inf_lib', 'inf_target' }
