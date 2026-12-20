function le_minions:panel/reg/refresh
function le_minions:panel/count
tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Status","color":"white","bold":true}]
tellraw @s ""
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Installed: ","color":"white","hover_event":{"action":"show_text","value":"Registered minions, loaded or not"}},{"score":{"name":"#n_all","objective":"leMinions.temp"},"color":"white","bold":true},{"text":"    ","color":"gray"},{"text":"Working: ","color":"white","hover_event":{"action":"show_text","value":"Not paused, full or blocked"}},{"score":{"name":"#n_work","objective":"leMinions.temp"},"color":"green","bold":true}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Paused: ","color":"white","hover_event":{"action":"show_text","value":"Turned off, paused here or by Peaceful"}},{"score":{"name":"#n_paused","objective":"leMinions.temp"},"color":"yellow","bold":true},{"text":"    ","color":"gray"},{"text":"Full: ","color":"white","hover_event":{"action":"show_text","value":"Storage full"}},{"score":{"name":"#n_full","objective":"leMinions.temp"},"color":"red","bold":true}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Blocked: ","color":"white","hover_event":{"action":"show_text","value":"No space, soil or loaded chunk to work on"}},{"score":{"name":"#n_blk","objective":"leMinions.temp"},"color":"red","bold":true},{"text":"    ","color":"gray"},{"text":"Export errors: ","color":"white","hover_event":{"action":"show_text","value":"No single chest below, or the chest is full"}},{"score":{"name":"#n_xp","objective":"leMinions.temp"},"color":"gold","bold":true}]
execute if score #n_far leMinions.temp matches 1.. run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#n_far","objective":"leMinions.temp"},"color":"gray","bold":true},{"text":" unloaded (last known)","color":"gray","hover_event":{"action":"show_text","value":"Counted from the last time each one was loaded"}}]
execute if score .pause_all leMinions.config matches 1 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"All minions are paused.","color":"yellow"}]
execute if score .export_pause leMinions.config matches 1 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Chest export is paused.","color":"yellow"}]
tellraw @s ""
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Show problems","color":"gold","underlined":true,"hover_event":{"action":"show_text","value":"List full, blocked or export errors"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 7"}},{"text":"   ","color":"gray"},{"text":"Show all","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"List every registered minion"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 8"}}]
tellraw @s ""
tellraw @s ["",{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
function le_minions:sound/menu_page
