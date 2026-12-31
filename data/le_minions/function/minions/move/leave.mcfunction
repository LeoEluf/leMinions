# Executor: minion marker at the place it is leaving. Its stand and text get leMinions.mv_part; what belongs to the place goes away.
execute if entity @s[tag=leMinions.holo] run function le_minions:minions/holo/end
execute if entity @s[tag=leMinions.hunter] run function le_minions:minions/work/hunt/despawn
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
tag @e[tag=leMinions.mv_part] remove leMinions.mv_part
execute as @e[type=armor_stand,tag=leMinions.minion_as,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run tag @s add leMinions.mv_part
execute as @e[type=text_display,tag=leMinions.minion_display,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run tag @s add leMinions.mv_part
# Wood minions: the artificial sapling and the reserved spots. Real logs and leaves stay for the player, as in the removal.
execute as @e[type=block_display,tag=leMinions.tree_claim,distance=..6] if score @s leMinions.id = #minion_id leMinions.temp run kill @s
data remove entity @s data.leMinions.tree
data remove entity @s data.leMinions.trees
data remove entity @s data.leMinions.display.tree_wait
# Work area: cells and phase of the old place.
data remove entity @s data.leMinions.last_work
data remove entity @s data.leMinions.work_phase
data remove entity @s data.leMinions.fish
data remove entity @s data.leMinions.display.space
tag @s remove leMinions.warned
particle minecraft:cloud ~ ~.5 ~ 0 0 0 0.05 5 normal
# The barrel only holds menu icons here: return_unclaimed ran in this same call.
execute if block ~ ~-1 ~ barrel run data remove block ~ ~-1 ~ Items
execute if block ~ ~-1 ~ barrel run setblock ~ ~-1 ~ minecraft:air
