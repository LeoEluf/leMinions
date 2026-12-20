execute unless function le_minions:panel/allowed run return 0
# A profile only touches visual options. It never changes speed, yield, event chance, capacity or progress.
execute if score #v leMinions.temp matches 125 run scoreboard players set .animation leMinions.config 1
execute if score #v leMinions.temp matches 125 run scoreboard players set .rotation leMinions.config 1
execute if score #v leMinions.temp matches 125 run scoreboard players set .text_display leMinions.config 1
execute if score #v leMinions.temp matches 125 run scoreboard players set .mob_detail leMinions.config 1
execute if score #v leMinions.temp matches 125 run scoreboard players set .mob_dist leMinions.config 1
execute if score #v leMinions.temp matches 125 run tag @s remove leMinions.part_reduced
execute if score #v leMinions.temp matches 125 run tag @s remove leMinions.part_off
execute if score #v leMinions.temp matches 125 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" applied the Quality visual profile for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 126 run scoreboard players set .animation leMinions.config 1
execute if score #v leMinions.temp matches 126 run scoreboard players set .rotation leMinions.config -1
execute if score #v leMinions.temp matches 126 run scoreboard players set .text_display leMinions.config 1
execute if score #v leMinions.temp matches 126 run scoreboard players set .mob_detail leMinions.config 1
execute if score #v leMinions.temp matches 126 run scoreboard players set .mob_dist leMinions.config 1
execute if score #v leMinions.temp matches 126 run tag @s add leMinions.part_reduced
execute if score #v leMinions.temp matches 126 run tag @s remove leMinions.part_off
execute if score #v leMinions.temp matches 126 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" applied the Balanced visual profile for all players.","color":"gray"}]
execute if score #v leMinions.temp matches 127 run scoreboard players set .animation leMinions.config -1
execute if score #v leMinions.temp matches 127 run scoreboard players set .rotation leMinions.config -2
execute if score #v leMinions.temp matches 127 run scoreboard players set .text_display leMinions.config -1
execute if score #v leMinions.temp matches 127 run scoreboard players set .mob_detail leMinions.config -1
execute if score #v leMinions.temp matches 127 run scoreboard players set .mob_dist leMinions.config -1
execute if score #v leMinions.temp matches 127 run tag @s remove leMinions.part_reduced
execute if score #v leMinions.temp matches 127 run tag @s add leMinions.part_off
execute if score #v leMinions.temp matches 127 run tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"selector":"@s"},{"text":" applied the Light visual profile for all players.","color":"gray"}]
function le_minions:panel/apply
function le_minions:panel/page/mobs
