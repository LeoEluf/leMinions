# Last step of update_time_action. @s leMinions.time_action is in tenths of a tick.
execute store result score #area_pct leMinions.temp run data get entity @s data.leMinions.area.time_pct
execute store result score #area_floor leMinions.temp run data get storage le_minions:stats areas.min_ticks
scoreboard players operation #area_floor leMinions.temp < @s leMinions.time_action
scoreboard players operation @s leMinions.time_action *= #area_pct leMinions.temp
scoreboard players operation @s leMinions.time_action /= #100 leMinions.temp
scoreboard players operation @s leMinions.time_action > #area_floor leMinions.temp
