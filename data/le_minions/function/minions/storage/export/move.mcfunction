# Position: the container. One stack at most. Sets #exported, and #export_loot for an unopened loot chest.
scoreboard players set #exported leMinions.temp 0
execute unless block ~ ~ ~ #le_minions:export_target[type=left] unless block ~ ~ ~ #le_minions:export_target[type=right] run function le_minions:minions/storage/export/container
execute if block ~ ~ ~ #le_minions:export_target[type=left] run function le_minions:minions/storage/export/double
execute if block ~ ~ ~ #le_minions:export_target[type=right] run function le_minions:minions/storage/export/double
