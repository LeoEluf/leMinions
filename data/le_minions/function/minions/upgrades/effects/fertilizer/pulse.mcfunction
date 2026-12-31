# Executor: minion marker with the upgrade, turned on, at its position; every 8 ticks. Works once every 600 ticks.
# Find who accepts -> take the bone meal -> give the charges. Nobody accepts: nothing is spent.
scoreboard players remove @s leMinions.fert_wait 8
execute if score @s leMinions.fert_wait matches 1.. run return 0
scoreboard players set @s leMinions.fert_wait 600
scoreboard players set #fz_left leMinions.temp 0
execute if data entity @s data.leMinions.stock[{id:"bone_meal"}] store result score #fz_left leMinions.temp run data get entity @s data.leMinions.stock[{id:"bone_meal"}].count
execute unless score #fz_left leMinions.temp matches 1.. run return 0
execute if score #fz_left leMinions.temp matches 5.. run scoreboard players set #fz_left leMinions.temp 4
scoreboard players operation #fz_from leMinions.temp = #fz_left leMinions.temp
execute as @e[type=marker,tag=leMinions.farmer,distance=..16,sort=nearest] run function le_minions:minions/work/fert/ask
scoreboard players operation #fz_left leMinions.temp -= #fz_from leMinions.temp
execute if score #fz_left leMinions.temp matches 0 run return 0
data modify storage le_minions:stats fert_change set value {id:"bone_meal"}
execute store result storage le_minions:stats fert_change.delta int -1 run scoreboard players get #fz_left leMinions.temp
scoreboard players set #fz_done leMinions.temp 0
execute store result score #fz_done leMinions.temp run function le_minions:minions/storage/change with storage le_minions:stats fert_change
execute if score #fz_done leMinions.temp matches 1 as @e[type=marker,tag=leMinions.fert_in,distance=..16] at @s run function le_minions:minions/work/fert/give
tag @e[type=marker,tag=leMinions.fert_in,distance=..16] remove leMinions.fert_in
return 1
