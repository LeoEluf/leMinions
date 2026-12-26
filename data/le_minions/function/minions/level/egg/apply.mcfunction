# Adds level data to the egg just created in the service shulker.
# storage le_minions:stats egg_progress: absent = new egg; otherwise the data of the minion or egg being returned.
# An egg from before levels (no level_schema) is returned as it was, so it still installs at level 4.
execute if data storage le_minions:stats egg_progress unless data storage le_minions:stats egg_progress.level_schema run return run data remove storage le_minions:stats egg_progress
execute in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.level_schema set value "1"
# Lines above the level: total made, stored mob XP and look. A minion that never produced or changed adds nothing.
execute if data storage le_minions:stats egg_progress run function le_minions:minions/level/egg/extras
scoreboard players set #egg_xp leMinions.temp 0
execute store result score #egg_xp leMinions.temp run data get storage le_minions:stats egg_progress.xp
# No progress: identical to a crafted egg, so new eggs stack.
execute if score #egg_xp leMinions.temp matches 1.. run function le_minions:minions/level/egg/progress
# Pantry pins go back with the egg and return to the marker on install.
execute if data storage le_minions:stats egg_progress.pantry in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.pantry set from storage le_minions:stats egg_progress.pantry
data remove storage le_minions:stats egg_progress
