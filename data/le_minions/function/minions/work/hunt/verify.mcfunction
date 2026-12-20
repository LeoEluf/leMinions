# Argument: mob. Rebuilds when an entity was lost, converted (lightning) or duplicated.
function le_minions:minions/work/hunt/mark
function le_minions:minions/work/hunt/count
scoreboard players set #hunt_mobs leMinions.temp 0
scoreboard players set #hunt_boxes leMinions.temp 0
$execute store result score #hunt_mobs leMinions.temp if entity @e[type=$(mob),tag=leMinions.hunt_mine,distance=..7]
execute store result score #hunt_boxes leMinions.temp if entity @e[type=minecraft:interaction,tag=leMinions.hunt_mine,distance=..7]
execute if score #hunt_mobs leMinions.temp = #hunt_count leMinions.temp if score #hunt_boxes leMinions.temp = #hunt_count leMinions.temp run return 1
function le_minions:minions/work/hunt/despawn
function le_minions:minions/work/hunt/materialize
