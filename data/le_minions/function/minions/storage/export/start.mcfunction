# Executor: minion marker, positioned at the block below its barrel. Exports at most one stack per check (two with the Gold milestone).
# Destinations: tag le_minions:export_target. A double chest is two containers of 27 slots: the half below the barrel
# is tried first, the other half only when nothing could move into it.
# Within one half: a matching partial stack before an empty slot; products in stock order, the next one only when the
# previous could not move.
execute unless block ~ ~ ~ #le_minions:export_target run return run function le_minions:panel/export_state {v:1}
execute if data block ~ ~ ~ LootTable run return run function le_minions:panel/export_state {v:1}
# The barrel of another minion is its menu, not a container.
execute if block ~ ~ ~ minecraft:barrel positioned ~ ~1 ~ if entity @e[type=marker,tag=leMinions.minion,distance=..0.6] run return run function le_minions:panel/export_state {v:1}
execute unless data entity @s data.leMinions.stock[0] run return run function le_minions:panel/export_state {v:0}
# Fertilizer: only the seeds and bone meal it keeps are left, so there is nothing to export.
execute if entity @s[tag=leMinions.fertilizer] run data modify storage le_minions:stats export_queue set from entity @s data.leMinions.stock
execute if entity @s[tag=leMinions.fertilizer] run function le_minions:minions/upgrades/effects/fertilizer/hold
execute if entity @s[tag=leMinions.fertilizer] unless data storage le_minions:stats export_queue[0] run return run function le_minions:panel/export_state {v:0}
scoreboard players set #export_loot leMinions.temp 0
function le_minions:minions/storage/export/move
execute if score #export_loot leMinions.temp matches 1 run return run function le_minions:panel/export_state {v:1}
execute if score #exported leMinions.temp matches 1 run function le_minions:panel/export_state {v:0}
execute if score #exported leMinions.temp matches 0 run function le_minions:panel/export_state {v:2}
# Gold milestone: one more stack in the same check. Its result does not change the state shown.
execute if score #exported leMinions.temp matches 1 if data entity @s data.leMinions.bonus.stacks if data entity @s data.leMinions.stock[0] run function le_minions:minions/storage/export/move
