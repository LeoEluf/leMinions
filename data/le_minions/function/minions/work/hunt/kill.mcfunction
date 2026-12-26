# Executor: owner marker at its position. The only reward rule, for the player and the minion. Argument: n of the mob.
# The loot of a mob is rolled once (loot/roll) and saved in its entry. It is paid only when all of it fits; until then
# the mob stays with the same result. The entry is removed before paying, so no path can pay the same mob twice.
$execute unless data entity @s data.leMinions.hunt.mobs[{n:$(n)}] run return fail
$execute unless data entity @s data.leMinions.hunt.mobs[{n:$(n)}].loot run function le_minions:minions/work/hunt/loot/roll {n:$(n)}
$execute unless data entity @s data.leMinions.hunt.mobs[{n:$(n)}].loot run return fail
$data modify storage le_minions:stats loot_all set from entity @s data.leMinions.hunt.mobs[{n:$(n)}].loot
scoreboard players set #loot_total leMinions.temp 0
data modify storage le_minions:stats loot_queue set from storage le_minions:stats loot_all
function le_minions:minions/work/hunt/loot/sum
execute store result score #loot_free leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #made_from leMinions.temp = #stock_used leMinions.temp
scoreboard players operation #loot_free leMinions.temp -= #stock_used leMinions.temp
execute if score #loot_total leMinions.temp > #loot_free leMinions.temp run return run function le_minions:minions/work/hunt/loot/wait
$data remove entity @s data.leMinions.hunt.mobs[{n:$(n)}]
data remove entity @s data.leMinions.hunt.need
# Upgrade: cooked meat. Counts do not change, so the space check above still holds.
data modify storage le_minions:stats loot_event set from entity @s data.leMinions.stats
execute if function le_minions:minions/upgrades/effects/cooking/active run function le_minions:minions/upgrades/effects/cooking/apply
data modify storage le_minions:stats loot_queue set from storage le_minions:stats loot_all
function le_minions:minions/work/hunt/loot/deposit
function le_minions:minions/level/xp
function le_minions:minions/work/hunt/loot/event with storage le_minions:stats loot_event
# Statistics: every unit credited above, before the Compactor. Then the experience of the mob.
execute store result score #made leMinions.temp run data get entity @s data.leMinions.item_count
scoreboard players operation #made leMinions.temp -= #made_from leMinions.temp
function le_minions:minions/stats/made
function le_minions:minions/work/hunt/exp/add
execute if function le_minions:minions/upgrades/effects/compactor/active run function le_minions:minions/upgrades/effects/compactor/run
tag @s add leMinions.ui_dirty
$execute if entity @s[tag=leMinions.hunt_body] run function le_minions:minions/work/hunt/gone {n:$(n),effect:1}
# Read only by hunt/hit: this kill counts as an accepted hit.
scoreboard players set #hit_accepted leMinions.temp 1
return 1
