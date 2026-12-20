execute in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.level set from storage le_minions:stats egg_progress.level
execute in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.xp set from storage le_minions:stats egg_progress.xp
execute in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.xp_rem set from storage le_minions:stats egg_progress.xp_rem
function le_minions:minions/level/egg/lore with storage le_minions:stats egg_progress
