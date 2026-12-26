execute unless function le_minions:panel/allowed run return 0
# Precedence: a minion is paused while turned off itself, or any of the All, family or hostile pauses covers it.
execute if score .pause_all leMinions.config matches 1 if score #v leMinions.temp matches 403 run return run function le_minions:panel/bulk/all_first
execute if score .pause_all leMinions.config matches 1 if score #v leMinions.temp matches 421..426 run return run function le_minions:panel/bulk/all_first
scoreboard players operation @s leMinions.pend = #v leMinions.temp
scoreboard players add #token leMinions.config 1
scoreboard players operation @s leMinions.token = #token leMinions.config
function le_minions:panel/reg/refresh
function le_minions:panel/bulk/scope
tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Confirm","color":"white","bold":true}]
tellraw @s ""
execute if score #v leMinions.temp matches 400 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause all minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 401 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume all minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 402 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause hostile mob minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 403 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume hostile mob minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 404 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause chest export?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 405 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume chest export?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 411 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause Mining minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 421 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume Mining minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 412 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause Gravity minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 422 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume Gravity minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 413 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause Farming minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 423 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume Farming minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 414 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause Trees minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 424 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume Trees minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 415 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause Mobs minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 416 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Pause Fishing minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 425 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume Mobs minions?","color":"yellow","bold":true}]
execute if score #v leMinions.temp matches 426 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Resume Fishing minions?","color":"yellow","bold":true}]
execute unless score #v leMinions.temp matches 404..405 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"Covers: ","color":"gray","hover_event":{"action":"show_text","value":"Minions this action covers. Some may already be in that state."}},{"score":{"name":"#in_live","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" loaded, ","color":"gray"},{"score":{"name":"#in_far","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" unloaded","color":"gray"}]
execute if score #v leMinions.temp matches 404..405 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"With export on: ","color":"gray","hover_event":{"action":"show_text","value":"Minions this action covers. Some may already be in that state."}},{"score":{"name":"#in_live","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" loaded, ","color":"gray"},{"score":{"name":"#in_far","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" unloaded","color":"gray"}]
execute if score #v leMinions.temp matches 411..426 run data modify storage le_minions:panel ok.back set value 9
execute unless score #v leMinions.temp matches 411..426 run data modify storage le_minions:panel ok.back set value 3
scoreboard players operation #cmd leMinions.temp = @s leMinions.token
scoreboard players add #cmd leMinions.temp 1000000
execute store result storage le_minions:panel ok.cmd int 1 run scoreboard players get #cmd leMinions.temp
tellraw @s ""
function le_minions:panel/bulk/buttons with storage le_minions:panel ok
function le_minions:sound/menu_page
