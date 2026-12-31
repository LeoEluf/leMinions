tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Home","color":"white","bold":true}]
tellraw @s ""
tellraw @s ["",{"text":"Minions","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"Placed minions"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Status","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"How many are working, paused, full or blocked"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 13"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Minion list","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Every registered minion, with filters"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 8"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause & export","color":"gold","underlined":true,"hover_event":{"action":"show_text","value":"Stop or resume many minions at once. Asks before it does anything."},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 3"}}]
tellraw @s ""
tellraw @s ["",{"text":"Settings","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"Appearance and sound"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Visual","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Animations, particles, mobs and profiles"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 4"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Sounds & alerts","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Your own sounds and hotbar alerts"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 5"}}]
tellraw @s ""
tellraw @s ["",{"text":"More","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"About LeMinions"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Minion Handbook","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Get the help book, or update the one you carry. Only you receive it."},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 15"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Links","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Download pages, source code and bug reports"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 14"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Help","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"How resuming and permissions work"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 2"}}]
tellraw @s ""
tellraw @s ["",{"text":"LeMinions ","color":"dark_gray","hover_event":{"action":"show_text","value":"Installed version"}},{"nbt":"dp_version.text","storage":"le_minions:stats","color":"dark_gray","interpret":true}]
function le_minions:sound/menu_page
