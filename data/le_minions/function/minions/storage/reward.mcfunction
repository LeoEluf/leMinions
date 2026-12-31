execute store result score #roll_max leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #made_from leMinions.temp = #stock_used leMinions.temp
scoreboard players operation #roll_max leMinions.temp -= #stock_used leMinions.temp
# Seed producing crops reserve one slot so a small harvest still fits.
scoreboard players set #seed_max leMinions.temp 0
# DISABLED 2026-12-19: discarding seeds is now only the discard_seeds_saplings upgrade. The saved ignore_seeds is ignored.
#execute if data entity @s data.leMinions.stats.seed_max unless data entity @s data.leMinions{ignore_seeds:1b} if data entity @s data.leMinions.stats.seed_item store result score #seed_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if data entity @s data.leMinions.stats.seed_max if data entity @s data.leMinions.stats.seed_item store result score #seed_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
# DISABLED 2026-12-19: discarding seeds is now only the discard_seeds_saplings upgrade. The saved ignore_seeds is ignored.
#execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions{ignore_seeds:1b} unless data entity @s data.leMinions.stats.seed_item if data entity @s data.leMinions.stats.seed_max store result score #seed_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item if data entity @s data.leMinions.stats.seed_max store result score #seed_max leMinions.temp run data get entity @s data.leMinions.stats.seed_max 1
# Upgrade: seeds are discarded, so they need no reserved slot. Replanting does not use stored seeds.
execute if score #seed_max leMinions.temp matches 1.. if function le_minions:minions/upgrades/effects/discard_seeds_saplings/active run scoreboard players set #seed_max leMinions.temp 0
execute if score #seed_max leMinions.temp matches 1.. run scoreboard players remove #roll_max leMinions.temp 1
execute store result score #configured_yield leMinions.temp run data get entity @s data.leMinions.stats.count 1
scoreboard players operation #roll_max leMinions.temp < #configured_yield leMinions.temp
execute unless score #roll_max leMinions.temp matches 1.. run return fail
data modify storage le_minions:stats reward set value {}
data modify storage le_minions:stats reward.id set from entity @s data.leMinions.stats.item
execute store result storage le_minions:stats reward.max int 1 run scoreboard players get #roll_max leMinions.temp
# Which upgrade changed the product id (for the progress advancements, granted only after the credit).
scoreboard players set #silk_used leMinions.temp 0
scoreboard players set #smelt_used leMinions.temp 0
# Upgrade: the product is the block itself.
execute if function le_minions:minions/upgrades/effects/silk_touch/active run function le_minions:progress/apply_silk
# Upgrade: the product comes out smelted (the rare event bonus reuses this id).
execute if function le_minions:minions/upgrades/effects/smelter/active run function le_minions:progress/apply_smelter
scoreboard players set #reward_applied leMinions.temp 0
execute unless function le_minions:minions/upgrades/effects/fortune/active store result score #reward_applied leMinions.temp run function le_minions:minions/storage/roll_reward with storage le_minions:stats reward
execute if function le_minions:minions/upgrades/effects/fortune/active store result score #reward_applied leMinions.temp run function le_minions:minions/upgrades/effects/fortune/roll with storage le_minions:stats reward
execute unless score #reward_applied leMinions.temp matches 1 run return fail
# XP: only here, after the product is in the stock.
function le_minions:minions/level/xp
execute if score #silk_used leMinions.temp matches 1 run function le_minions:progress/nearby {adv:"precise_choice"}
execute if score #smelt_used leMinions.temp matches 1 run function le_minions:progress/nearby {adv:"mine_to_furnace"}
# Primary yield of this action, kept for the rare event (seeds reuse the reward storage).
data modify storage le_minions:stats event set value {}
data modify storage le_minions:stats event.id set from storage le_minions:stats reward.id
execute store result score #event_bonus leMinions.temp run data get storage le_minions:stats reward.delta
execute store result storage le_minions:stats event.chance int 1 run scoreboard players get #event_chance leMinions.temp
scoreboard players set #seed_applied leMinions.temp 1
execute if score #seed_max leMinions.temp matches 1.. store result score #seed_applied leMinions.temp run function le_minions:minions/storage/reward/seed
execute if score #seed_applied leMinions.temp matches 1 if data entity @s data.leMinions.stats.secondary_item run function le_minions:minions/storage/reward/secondary
execute if score #seed_applied leMinions.temp matches 1 run function le_minions:minions/event/roll
# Bonus: chance of one more unit of the primary product, after the seeds took their reserved slot.
execute if score #seed_applied leMinions.temp matches 1 if data entity @s data.leMinions.bonus.yield run data modify storage le_minions:stats perk_in set value {}
execute if score #seed_applied leMinions.temp matches 1 if data entity @s data.leMinions.bonus.yield run data modify storage le_minions:stats perk_in.id set from storage le_minions:stats event.id
execute if score #seed_applied leMinions.temp matches 1 if data entity @s data.leMinions.bonus.yield run function le_minions:minions/perks/yield

# Statistics: every unit credited above, before the Compactor.
execute store result score #made leMinions.temp run data get entity @s data.leMinions.item_count
scoreboard players operation #made leMinions.temp -= #made_from leMinions.temp
function le_minions:minions/stats/made
execute unless score #seed_applied leMinions.temp matches 1 run return fail
# Upgrade: spare seeds become bone meal.
execute if entity @s[tag=leMinions.fertilizer] run function le_minions:minions/upgrades/effects/fertilizer/convert
# Upgrade: pack complete groups into blocks.
execute if function le_minions:minions/upgrades/effects/compactor/active run function le_minions:minions/upgrades/effects/compactor/run
return 1
