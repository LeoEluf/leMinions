# Positioned at the trunk base of a free side.
execute unless loaded ~-1 ~ ~-1 run return run scoreboard players add #holo_unloaded leMinions.temp 1
execute unless loaded ~1 ~ ~-1 run return run scoreboard players add #holo_unloaded leMinions.temp 1
execute unless loaded ~-1 ~ ~1 run return run scoreboard players add #holo_unloaded leMinions.temp 1
execute unless loaded ~1 ~ ~1 run return run scoreboard players add #holo_unloaded leMinions.temp 1
scoreboard players set #holo_spot leMinions.temp 0
# Soil under the trunk.
execute unless block ~ ~-1 ~ #le_minions:type_4/soil run function le_minions:minions/holo/tree/no_soil
# Cells a tree can occupy: trunk, leaf layers from height 2, and the top cross (height 4 or 5).
execute positioned ~0 ~0 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~1 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~2 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~2 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~2 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~2 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~2 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~2 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~2 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~2 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~2 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~3 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~3 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~3 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~3 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~3 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~3 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~3 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~3 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~3 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~4 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~1 ~4 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~-1 ~4 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~4 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute positioned ~0 ~4 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~1 ~4 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~1 ~4 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~-1 ~4 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~-1 ~4 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~0 ~5 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~1 ~5 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~-1 ~5 ~0 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~0 ~5 ~1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
execute if score #holo_height leMinions.temp matches 5 positioned ~0 ~5 ~-1 unless block ~ ~ ~ #le_minions:type_4/clear unless block ~ ~ ~ #minecraft:leaves[persistent=false,distance=7] run function le_minions:minions/holo/tree/blocked
# Another minion already claimed an overlapping area.
execute if function le_minions:minions/work/tree/claim/other run function le_minions:minions/holo/tree/claimed
execute if score #holo_spot leMinions.temp matches 0 run function le_minions:minions/holo/tree/clear
