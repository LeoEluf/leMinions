# storage le_minions:stats egg_progress: data of the minion or egg being returned. Copies what 1.7 added to the marker.
execute if data storage le_minions:stats egg_progress.look in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.look set from storage le_minions:stats egg_progress.look
execute if data storage le_minions:stats egg_progress.look in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:lore" insert 1 value "§7Custom look"
execute if data storage le_minions:stats egg_progress.look.nick run data modify storage le_minions:stats egg_nick set value {text:"§7Name: ",extra:[""]}
execute if data storage le_minions:stats egg_progress.look.nick run data modify storage le_minions:stats egg_nick.extra[0] set from storage le_minions:stats egg_progress.look.nick
execute if data storage le_minions:stats egg_progress.look.nick in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:lore" insert 1 from storage le_minions:stats egg_nick
data remove storage le_minions:stats egg_nick
# A drawn choice keeps its options.
execute if data storage le_minions:stats egg_progress.offer in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.offer set from storage le_minions:stats egg_progress.offer
# Earned bonuses: only perks[]; the sum is rebuilt on install.
scoreboard players set #egg_perks leMinions.temp 0
execute if data storage le_minions:stats egg_progress.perks[0] store result score #egg_perks leMinions.temp run data get storage le_minions:stats egg_progress.perks
execute if score #egg_perks leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.perks set from storage le_minions:stats egg_progress.perks
execute if score #egg_perks leMinions.temp matches 1.. store result storage le_minions:stats egg_progress.perk_count int 1 run scoreboard players get #egg_perks leMinions.temp
execute if score #egg_perks leMinions.temp matches 1.. run function le_minions:minions/level/egg/perks_lore with storage le_minions:stats egg_progress
execute store result score #egg_bank leMinions.temp run data get storage le_minions:stats egg_progress.xp_bank
execute store result score #egg_rem leMinions.temp run data get storage le_minions:stats egg_progress.xp_bank_rem
execute if score #egg_bank leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.xp_bank set from storage le_minions:stats egg_progress.xp_bank
execute if score #egg_rem leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.xp_bank_rem set from storage le_minions:stats egg_progress.xp_bank_rem
execute if score #egg_bank leMinions.temp matches 1.. run function le_minions:minions/level/egg/bank_lore with storage le_minions:stats egg_progress
execute store result score #egg_made leMinions.temp run data get storage le_minions:stats egg_progress.made
execute if score #egg_made leMinions.temp matches 1.. in overworld run data modify block 99999 -64 99999 Items[0].components."minecraft:entity_data".data.made set from storage le_minions:stats egg_progress.made
execute if score #egg_made leMinions.temp matches 1.. run function le_minions:minions/level/egg/made_lore with storage le_minions:stats egg_progress
