# Positioned at one cell of the work layer. Green: usable. Red: no soil or support. Yellow: occupied.
$execute store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
# A spot taken by another minion shows as occupied, the same rule as work/get_grid/cell.
scoreboard players set #area_taken leMinions.temp 0
execute if score #area_near leMinions.temp matches 1 if score #cell leMinions.temp matches 1 if entity @e[type=marker,tag=leMinions.minion,distance=..0.5] run scoreboard players set #area_taken leMinions.temp 1
execute if score #area_near leMinions.temp matches 1 if score #cell leMinions.temp matches 3 if entity @e[type=marker,tag=leMinions.minion,distance=..0.5] run scoreboard players set #area_taken leMinions.temp 1
execute if score #area_taken leMinions.temp matches 1 run scoreboard players set #cell leMinions.temp 0
execute if score #cell leMinions.temp matches 1.. run return run function le_minions:minions/holo/grid/ready
# An empty cell the minion cannot use lacks support (type 2) or soil (type 3).
execute unless data storage le_minions:stats get_grid{type:"1"} unless score #area_taken leMinions.temp matches 1 if block ~ ~ ~ minecraft:air run return run function le_minions:minions/holo/grid/missing
scoreboard players add #holo_yellow leMinions.temp 1
particle minecraft:dust{color:[1.0,0.85,0.0],scale:1.0} ~ ~0.5 ~ 0.5 0.5 0.5 0 14 force @a[tag=leMinions.holo_viewer]
