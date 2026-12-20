# Positioned at one cell. Queues it when the minion can act there.
$execute store result score #cell leMinions.temp run function le_minions:minions/work/get_grid/check_block/$(check) with storage le_minions:stats get_grid.criteria
# Never place, plant or till where another minion stands.
execute if score #area_near leMinions.temp matches 1 if score #cell leMinions.temp matches 1 if entity @e[type=marker,tag=leMinions.minion,distance=..0.5] run return 0
execute if score #area_near leMinions.temp matches 1 if score #cell leMinions.temp matches 3 if entity @e[type=marker,tag=leMinions.minion,distance=..0.5] run return 0
execute if score #cell leMinions.temp matches 1.. run function le_minions:minions/work/get_grid/record
