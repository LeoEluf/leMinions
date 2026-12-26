# Executor: minion marker at its own position. Dresses its armor stand: catalog look, then data.leMinions.look on top.
# Safe to repeat. The offhand item of the catalog is not touched.
data modify storage le_minions:stats look_args set from entity @s data.leMinions.stats
execute if data entity @s data.leMinions.look.color run data modify storage le_minions:stats look_args.color set from entity @s data.leMinions.look.color
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..4] if score @s leMinions.id = #minion_id leMinions.temp run tag @s add leMinions.dressing
execute as @e[type=armor_stand,tag=leMinions.dressing,distance=..4,limit=1] run function le_minions:minions/look/wear with storage le_minions:stats look_args
execute if data entity @s data.leMinions.look.hat run data modify entity @e[type=armor_stand,tag=leMinions.dressing,distance=..4,limit=1] equipment.head set from entity @s data.leMinions.look.hat
execute if data entity @s data.leMinions.look.tool run data modify entity @e[type=armor_stand,tag=leMinions.dressing,distance=..4,limit=1] equipment.mainhand set from entity @s data.leMinions.look.tool
tag @e[type=armor_stand,tag=leMinions.dressing] remove leMinions.dressing
data remove storage le_minions:stats look_args
