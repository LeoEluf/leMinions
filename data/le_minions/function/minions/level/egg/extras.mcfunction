# storage le_minions:stats egg_progress: data of the minion or egg being returned. Copies what 1.7 added to the marker.
execute if data storage le_minions:stats egg_progress.look in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.look set from storage le_minions:stats egg_progress.look
execute if data storage le_minions:stats egg_progress.look in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:lore" insert 1 value "§7Custom look"
execute store result score #egg_bank leMinions.temp run data get storage le_minions:stats egg_progress.xp_bank
execute store result score #egg_rem leMinions.temp run data get storage le_minions:stats egg_progress.xp_bank_rem
execute if score #egg_bank leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.xp_bank set from storage le_minions:stats egg_progress.xp_bank
execute if score #egg_rem leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.xp_bank_rem set from storage le_minions:stats egg_progress.xp_bank_rem
execute if score #egg_bank leMinions.temp matches 1.. run function le_minions:minions/level/egg/bank_lore with storage le_minions:stats egg_progress
execute store result score #egg_made leMinions.temp run data get storage le_minions:stats egg_progress.made
execute if score #egg_made leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.made set from storage le_minions:stats egg_progress.made
execute if score #egg_made leMinions.temp matches 1.. run function le_minions:minions/level/egg/made_lore with storage le_minions:stats egg_progress
