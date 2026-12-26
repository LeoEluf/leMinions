scoreboard players operation #token_in leMinions.temp = #v leMinions.temp
scoreboard players remove #token_in leMinions.temp 1000000
execute unless score @s leMinions.pend matches 400.. run return run function le_minions:panel/bulk/expired
execute unless score #token_in leMinions.temp = @s leMinions.token run return run function le_minions:panel/bulk/expired
execute unless function le_minions:panel/allowed run return 0
function le_minions:panel/reg/refresh
function le_minions:panel/bulk/scope
scoreboard players operation #before leMinions.temp = #in_paused leMinions.temp
# Export: minions with export on are affected only when the world switch really changes.
scoreboard players operation #x_before leMinions.temp = .export_pause leMinions.config
execute if score #code leMinions.temp matches 400 run scoreboard players set .pause_all leMinions.config 1
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_all leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_hostile leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_f1 leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_f2 leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_f3 leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_f4 leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_f5 leMinions.config 0
execute if score #code leMinions.temp matches 401 run scoreboard players set .pause_f6 leMinions.config 0
execute if score #code leMinions.temp matches 402 run scoreboard players set .pause_hostile leMinions.config 1
execute if score #code leMinions.temp matches 403 run scoreboard players set .pause_hostile leMinions.config 0
execute if score #code leMinions.temp matches 404 run scoreboard players set .export_pause leMinions.config 1
execute if score #code leMinions.temp matches 405 run scoreboard players set .export_pause leMinions.config 0
execute if score #code leMinions.temp matches 411 run scoreboard players set .pause_f1 leMinions.config 1
execute if score #code leMinions.temp matches 421 run scoreboard players set .pause_f1 leMinions.config 0
execute if score #code leMinions.temp matches 412 run scoreboard players set .pause_f2 leMinions.config 1
execute if score #code leMinions.temp matches 422 run scoreboard players set .pause_f2 leMinions.config 0
execute if score #code leMinions.temp matches 413 run scoreboard players set .pause_f3 leMinions.config 1
execute if score #code leMinions.temp matches 423 run scoreboard players set .pause_f3 leMinions.config 0
execute if score #code leMinions.temp matches 414 run scoreboard players set .pause_f4 leMinions.config 1
execute if score #code leMinions.temp matches 424 run scoreboard players set .pause_f4 leMinions.config 0
execute if score #code leMinions.temp matches 415 run scoreboard players set .pause_f5 leMinions.config 1
execute if score #code leMinions.temp matches 416 run scoreboard players set .pause_f6 leMinions.config 1
execute if score #code leMinions.temp matches 425 run scoreboard players set .pause_f5 leMinions.config 0
execute if score #code leMinions.temp matches 426 run scoreboard players set .pause_f6 leMinions.config 0
function le_minions:panel/apply
execute if score #code leMinions.temp matches 400 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 402 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 411 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 412 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 413 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 414 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 415 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 416 run scoreboard players operation #in_paused leMinions.temp = #in_live leMinions.temp
execute if score #code leMinions.temp matches 400 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 402 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 411 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 412 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 413 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 414 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 415 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 416 run scoreboard players operation #in_paused leMinions.temp += #in_far leMinions.temp
execute if score #code leMinions.temp matches 401 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 403 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 421 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 422 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 423 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 424 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 425 run function le_minions:panel/bulk/scope
execute if score #code leMinions.temp matches 426 run function le_minions:panel/bulk/scope
scoreboard players operation #total leMinions.temp = #in_live leMinions.temp
scoreboard players operation #total leMinions.temp += #in_far leMinions.temp
scoreboard players operation #changed leMinions.temp = #in_paused leMinions.temp
scoreboard players operation #changed leMinions.temp -= #before leMinions.temp
execute if score #changed leMinions.temp matches ..-1 run scoreboard players operation #changed leMinions.temp *= #-1 leMinions.temp
execute if score #code leMinions.temp matches 404..405 run scoreboard players set #changed leMinions.temp 0
execute if score #code leMinions.temp matches 404..405 unless score #x_before leMinions.temp = .export_pause leMinions.config run scoreboard players operation #changed leMinions.temp = #total leMinions.temp
scoreboard players operation #same leMinions.temp = #total leMinions.temp
scoreboard players operation #same leMinions.temp -= #changed leMinions.temp
scoreboard players set @s leMinions.pend 0
execute if score #code leMinions.temp matches 400 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause all minions.","color":"gray"}]
execute if score #code leMinions.temp matches 401 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume all minions.","color":"gray"}]
execute if score #code leMinions.temp matches 402 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause hostile mob minions.","color":"gray"}]
execute if score #code leMinions.temp matches 403 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume hostile mob minions.","color":"gray"}]
execute if score #code leMinions.temp matches 404 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause export.","color":"gray"}]
execute if score #code leMinions.temp matches 405 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume export.","color":"gray"}]
execute if score #code leMinions.temp matches 411 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause mining minions.","color":"gray"}]
execute if score #code leMinions.temp matches 421 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume mining minions.","color":"gray"}]
execute if score #code leMinions.temp matches 412 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause gravity minions.","color":"gray"}]
execute if score #code leMinions.temp matches 422 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume gravity minions.","color":"gray"}]
execute if score #code leMinions.temp matches 413 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause farming minions.","color":"gray"}]
execute if score #code leMinions.temp matches 423 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume farming minions.","color":"gray"}]
execute if score #code leMinions.temp matches 414 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause trees minions.","color":"gray"}]
execute if score #code leMinions.temp matches 424 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume trees minions.","color":"gray"}]
execute if score #code leMinions.temp matches 415 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause mobs minions.","color":"gray"}]
execute if score #code leMinions.temp matches 416 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": pause fishing minions.","color":"gray"}]
execute if score #code leMinions.temp matches 425 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume mobs minions.","color":"gray"}]
execute if score #code leMinions.temp matches 426 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":": resume fishing minions.","color":"gray"}]
tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Done","color":"white","bold":true}]
tellraw @s ""
execute if score #code leMinions.temp matches 400 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" changed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" already so","color":"gray"}]
execute if score #code leMinions.temp matches 402 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" changed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" already so","color":"gray"}]
execute if score #code leMinions.temp matches 404..405 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" changed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" already so","color":"gray"}]
execute if score #code leMinions.temp matches 411..416 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" changed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" already so","color":"gray"}]
execute if score #code leMinions.temp matches 401 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" resumed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" unchanged","color":"gray","underlined":true,"hover_event":{"action":"show_text","value":"Already running, turned off at the barrel, Peaceful, or held by another pause"}}]
execute if score #code leMinions.temp matches 403 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" resumed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" unchanged","color":"gray","underlined":true,"hover_event":{"action":"show_text","value":"Already running, turned off at the barrel, Peaceful, or held by another pause"}}]
execute if score #code leMinions.temp matches 421..426 run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"#changed","objective":"leMinions.temp"},"color":"green","bold":true},{"text":" resumed, ","color":"gray"},{"score":{"name":"#same","objective":"leMinions.temp"},"color":"white","bold":true},{"text":" unchanged","color":"gray","underlined":true,"hover_event":{"action":"show_text","value":"Already running, turned off at the barrel, Peaceful, or held by another pause"}}]
tellraw @s ""
execute if score #code leMinions.temp matches 411..426 run tellraw @s ["",{"text":"‹","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Back to Pause by family"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 9"}},{"text":"   ","color":"gray"},{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
execute unless score #code leMinions.temp matches 411..426 run tellraw @s ["",{"text":"‹","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Back to Pause & export"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 3"}},{"text":"   ","color":"gray"},{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
function le_minions:sound/menu_page
