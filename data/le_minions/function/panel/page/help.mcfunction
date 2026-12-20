tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Help","color":"white","bold":true}]
tellraw @s ""
tellraw @s ["",{"text":"Rules","color":"#CCCCFF","bold":true,"hover_event":{"action":"show_text","value":"Hover each line"}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume and barrel switches","color":"white","hover_event":{"action":"show_text","value":"Resuming here never turns on a minion you turned off at its barrel."}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Who can change world options","color":"white","hover_event":{"action":"show_text","value":"Everyone, until an operator runs /function le_minions:admin.\nAfter that, only operators who ran it."}}]
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"What the menu changes","color":"white","hover_event":{"action":"show_text","value":"Options under Everyone change the whole world. Options under Only you change only your own view and sound."}}]
tellraw @s ""
tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Links","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Download pages, source code and bug reports"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 14"}}]
tellraw @s ""
tellraw @s ["",{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
function le_minions:sound/menu_page
