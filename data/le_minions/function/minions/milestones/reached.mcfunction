# Executor: minion marker, from stats/made: this credit reached the goal kept in the score leMinions.goal. One notice, also when it passes two.
function le_minions:minions/perks/sync
data modify storage le_minions:stats ms_say set value {tier:"Bronze"}
execute if score #ms_top leMinions.temp matches 2 run data modify storage le_minions:stats ms_say.tier set value "Silver"
execute if score #ms_top leMinions.temp matches 3 run data modify storage le_minions:stats ms_say.tier set value "Gold"
execute if score #ms_top leMinions.temp matches 4 run data modify storage le_minions:stats ms_say.tier set value "Diamond"
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0.25 30 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0.25 8 normal @a[tag=leMinions.part_reduced]
execute at @s run function le_minions:sound/level_up
execute at @s run function le_minions:minions/milestones/announce with storage le_minions:stats ms_say
data remove storage le_minions:stats ms_say
