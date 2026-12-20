# Positioned at a fitting spot. Rejects a spot on a minion or within 1.2 blocks of another mob.
execute if entity @e[type=minecraft:marker,tag=leMinions.minion,distance=..0.6] run return 0
execute if entity @e[type=minecraft:marker,tag=leMinions.hunt_claim,distance=..1.2] run return 0
data modify storage le_minions:stats hunt_add set value {x:0,y:0,z:0}
execute store result storage le_minions:stats hunt_add.x int 1 run scoreboard players get #area_dx leMinions.temp
execute store result storage le_minions:stats hunt_add.z int 1 run scoreboard players get #area_dz leMinions.temp
$data modify storage le_minions:stats hunt_add.y set value $(y)
data modify storage le_minions:stats hunt_cells append from storage le_minions:stats hunt_add
