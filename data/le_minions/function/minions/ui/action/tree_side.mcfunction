# Executor: wood minion marker, positioned at its barrel (ui/on_click → run_cmd); this_player is the validated clicker.
# Rotates the planting side North → East → South → West → All positions and marks the new point(s) once with particles.
execute unless data entity @s data.leMinions{type:"4"} run return 0
tag @s remove leMinions.warned
scoreboard players set #tree_side leMinions.temp 0
execute if data entity @s data.leMinions.wood{dir:"east"} run scoreboard players set #tree_side leMinions.temp 1
execute if data entity @s data.leMinions.wood{dir:"south"} run scoreboard players set #tree_side leMinions.temp 2
execute if data entity @s data.leMinions.wood{dir:"west"} run scoreboard players set #tree_side leMinions.temp 3
execute if data entity @s data.leMinions.wood{dir:"all"} run scoreboard players set #tree_side leMinions.temp 4
# One step ahead, or one back with #tree_back 1 (tree_side_back): five options, so 4 ahead = 1 back.
execute unless score #tree_back leMinions.temp matches 1 run scoreboard players add #tree_side leMinions.temp 1
execute if score #tree_back leMinions.temp matches 1 run scoreboard players add #tree_side leMinions.temp 4
execute if score #tree_side leMinions.temp matches 5.. run scoreboard players remove #tree_side leMinions.temp 5

execute if score #tree_side leMinions.temp matches 0 run data modify entity @s data.leMinions.wood.dir set value "north"
execute if score #tree_side leMinions.temp matches 1 run data modify entity @s data.leMinions.wood.dir set value "east"
execute if score #tree_side leMinions.temp matches 2 run data modify entity @s data.leMinions.wood.dir set value "south"
execute if score #tree_side leMinions.temp matches 3 run data modify entity @s data.leMinions.wood.dir set value "west"
# All positions keeps wood.next (the side tried next); running cycles stay where they are, on every switch.
execute if score #tree_side leMinions.temp matches 4 run data modify entity @s data.leMinions.wood.dir set value "all"

# The point is 2 blocks from the barrel on that side, one block up (the minion height). Same offsets as work/tree/planting/plant.
execute if score #tree_side leMinions.temp matches 0 positioned ~ ~1 ~-2 run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 1 positioned ~2 ~1 ~ run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 2 positioned ~ ~1 ~2 run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 3 positioned ~-2 ~1 ~ run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 4 positioned ~ ~1 ~-2 run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 4 positioned ~2 ~1 ~ run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 4 positioned ~ ~1 ~2 run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 4 positioned ~-2 ~1 ~ run function le_minions:minions/ui/action/tree_side_mark
execute if score #tree_side leMinions.temp matches 4 run advancement grant @a[tag=this_player,limit=1] only le_minions:progress/orchard
execute as @p[tag=this_player] at @s run function le_minions:sound/tree_side
tag @s add leMinions.ui_dirty
return 1
