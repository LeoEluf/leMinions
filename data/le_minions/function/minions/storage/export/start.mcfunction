# Executor: minion marker, positioned at the block below its barrel. Exports at most one stack per check.
# Destinations: tag le_minions:export_target. A double chest is two containers of 27 slots: the half below the barrel
# is tried first, the other half only when nothing could move into it.
# Within one half: a matching partial stack before an empty slot; products in stock order, the next one only when the
# previous could not move.
execute unless block ~ ~ ~ #le_minions:export_target run return run function le_minions:panel/export_state {v:1}
execute if data block ~ ~ ~ LootTable run return run function le_minions:panel/export_state {v:1}
# The barrel of another minion is its menu, not a container.
execute if block ~ ~ ~ minecraft:barrel positioned ~ ~1 ~ if entity @e[type=marker,tag=leMinions.minion,distance=..0.6] run return run function le_minions:panel/export_state {v:1}
execute unless data entity @s data.leMinions.stock[0] run return run function le_minions:panel/export_state {v:0}
scoreboard players set #exported leMinions.temp 0
scoreboard players set #export_loot leMinions.temp 0
execute unless block ~ ~ ~ #le_minions:export_target[type=left] unless block ~ ~ ~ #le_minions:export_target[type=right] run function le_minions:minions/storage/export/container
execute if block ~ ~ ~ #le_minions:export_target[type=left] run function le_minions:minions/storage/export/double
execute if block ~ ~ ~ #le_minions:export_target[type=right] run function le_minions:minions/storage/export/double
execute if score #export_loot leMinions.temp matches 1 run return run function le_minions:panel/export_state {v:1}
execute if score #exported leMinions.temp matches 1 run function le_minions:panel/export_state {v:0}
execute if score #exported leMinions.temp matches 0 run function le_minions:panel/export_state {v:2}
