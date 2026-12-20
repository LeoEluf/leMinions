# Executor: minion marker, from update_time_action. @s leMinions.time_action is in tenths of a tick.
execute store result score #extra_pct leMinions.temp run data get storage le_minions:stats areas.mob_extra_time_pct
scoreboard players operation @s leMinions.time_action *= #extra_pct leMinions.temp
scoreboard players operation @s leMinions.time_action /= #100 leMinions.temp
