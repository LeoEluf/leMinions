scoreboard players set #block_count leMinions.temp 1
scoreboard players set #seed_capacity_max leMinions.temp 0
# DISABLED 2026-12-19: discarding seeds is now only the discard_seeds_saplings upgrade. The saved ignore_seeds is ignored.
#execute if data entity @s data.leMinions.stats.seed_max unless data entity @s data.leMinions{ignore_seeds:1b} if data entity @s data.leMinions.stats.seed_item store result score #seed_capacity_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if data entity @s data.leMinions.stats.seed_max if data entity @s data.leMinions.stats.seed_item store result score #seed_capacity_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
# DISABLED 2026-12-19: discarding seeds is now only the discard_seeds_saplings upgrade. The saved ignore_seeds is ignored.
#execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions{ignore_seeds:1b} unless data entity @s data.leMinions.stats.seed_item if data entity @s data.leMinions.stats.seed_max store result score #seed_capacity_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item if data entity @s data.leMinions.stats.seed_max store result score #seed_capacity_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if score #seed_capacity_max leMinions.temp matches 1.. if function le_minions:minions/upgrades/effects/discard_seeds_saplings/active run scoreboard players set #seed_capacity_max leMinions.temp 0
execute if score #seed_capacity_max leMinions.temp matches 1.. run scoreboard players add #block_count leMinions.temp 1
# Mob minions: a rolled loot that did not fit reserves that many slots.
execute if data entity @s data.leMinions.hunt.need store result score #block_count leMinions.temp run data get entity @s data.leMinions.hunt.need 1
scoreboard players operation #max_storage_work leMinions.temp = #max_storage leMinions.temp
scoreboard players operation #max_storage_work leMinions.temp -= #block_count leMinions.temp
