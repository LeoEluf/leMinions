# Executor: minion marker with a player in reach, once per game minute: the hourly rate changes even when nothing is produced.
scoreboard players operation @s leMinions.rate_min = #minute leMinions.temp
tag @s add leMinions.ui_dirty
