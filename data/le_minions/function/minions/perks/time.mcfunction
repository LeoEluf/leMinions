# Last step of update_time_action, for minions with bonus.speed. @s leMinions.time_action is in tenths of a tick.
# Same floor as the area upgrade. bonus.time = tenths of a tick saved, for the head of the menu.
execute store result score #pk_v leMinions.temp run data get entity @s data.leMinions.bonus.speed
scoreboard players operation #pk_pct leMinions.temp = #100 leMinions.temp
scoreboard players operation #pk_pct leMinions.temp -= #pk_v leMinions.temp
scoreboard players operation #pk_pre leMinions.temp = @s leMinions.time_action
execute store result score #pk_floor leMinions.temp run data get storage le_minions:stats areas.min_ticks
scoreboard players operation #pk_floor leMinions.temp < @s leMinions.time_action
scoreboard players operation @s leMinions.time_action *= #pk_pct leMinions.temp
scoreboard players operation @s leMinions.time_action /= #100 leMinions.temp
scoreboard players operation @s leMinions.time_action > #pk_floor leMinions.temp
scoreboard players operation #pk_pre leMinions.temp -= @s leMinions.time_action
execute store result entity @s data.leMinions.bonus.time int 1 run scoreboard players get #pk_pre leMinions.temp
