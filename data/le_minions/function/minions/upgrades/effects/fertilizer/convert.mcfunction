# Executor: minion marker. 8 seeds become 1 bone meal, up to 16 stored; past that the seeds stay. Not production: runs after stats/made.
data modify storage le_minions:stats fert set value {seed:"wheat_seeds"}
execute if data entity @s data.leMinions.stats.seed_item run data modify storage le_minions:stats fert.seed set from entity @s data.leMinions.stats.seed_item
function le_minions:minions/upgrades/effects/fertilizer/count with storage le_minions:stats fert
scoreboard players operation #fz leMinions.temp = #fz_seeds leMinions.temp
scoreboard players operation #fz leMinions.temp /= #8 leMinions.temp
scoreboard players set #fz_room leMinions.temp 16
scoreboard players operation #fz_room leMinions.temp -= #fz_meal leMinions.temp
scoreboard players operation #fz leMinions.temp < #fz_room leMinions.temp
execute unless score #fz leMinions.temp matches 1.. run return 0
data modify storage le_minions:stats fert_change set value {}
data modify storage le_minions:stats fert_change.id set from storage le_minions:stats fert.seed
execute store result storage le_minions:stats fert_change.delta int -8 run scoreboard players get #fz leMinions.temp
scoreboard players set #fz_done leMinions.temp 0
execute store result score #fz_done leMinions.temp run function le_minions:minions/storage/change with storage le_minions:stats fert_change
execute unless score #fz_done leMinions.temp matches 1 run return 0
data modify storage le_minions:stats fert_change.id set value "bone_meal"
execute store result storage le_minions:stats fert_change.delta int 1 run scoreboard players get #fz leMinions.temp
return run function le_minions:minions/storage/change with storage le_minions:stats fert_change
