execute unless function le_minions:panel/allowed run return 0
# Rotation needs animation (same rule as before): -2 means "off because animation is off".
execute if score #v leMinions.temp matches 112 if score .animation leMinions.config matches -1 run return run function le_minions:panel/page/visual
execute if score #v leMinions.temp matches 110 run scoreboard players set .animation leMinions.config 1
execute if score #v leMinions.temp matches 111 run scoreboard players set .animation leMinions.config -1
execute if score #v leMinions.temp matches 112 run scoreboard players set .rotation leMinions.config 1
execute if score #v leMinions.temp matches 113 run scoreboard players set .rotation leMinions.config -1
execute if score #v leMinions.temp matches 114 run scoreboard players set .text_display leMinions.config 1
execute if score #v leMinions.temp matches 115 run scoreboard players set .text_display leMinions.config -1
execute if score #v leMinions.temp matches 128 run scoreboard players set .nametag leMinions.config 0
execute if score #v leMinions.temp matches 129 run scoreboard players set .nametag leMinions.config 1
execute if score #v leMinions.temp matches 130 run scoreboard players set .nametag leMinions.config 2
execute if score #v leMinions.temp matches 116 run scoreboard players set .mob_detail leMinions.config 1
execute if score #v leMinions.temp matches 117 run scoreboard players set .mob_detail leMinions.config -1
execute if score #v leMinions.temp matches 118 run scoreboard players set .mob_dist leMinions.config 1
execute if score #v leMinions.temp matches 119 run scoreboard players set .mob_dist leMinions.config -1
execute if score #v leMinions.temp matches 111 run scoreboard players set .rotation leMinions.config -2
execute if score #v leMinions.temp matches 110 if score .rotation leMinions.config matches -2 run scoreboard players set .rotation leMinions.config -1
execute if score #v leMinions.temp matches 110 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" turned animations on for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 111 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" turned animations off for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 112 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" turned rotation on for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 113 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" turned rotation off for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 114 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" turned text displays on for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 115 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" turned text displays off for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 116 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" set visual mob details to Full for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 117 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" set visual mob details to Minimal for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 118 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" set visual mob distance to Standard for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 119 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" set visual mob distance to Short for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 128 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" hid the names above minions for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 129 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" set the names above minions to Type for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 130 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" set the names above minions to Type and level for all players.","color":"gray"}]
function le_minions:panel/apply
execute if score #v leMinions.temp matches 116..119 run return run function le_minions:panel/page/mobs
function le_minions:panel/page/visual
