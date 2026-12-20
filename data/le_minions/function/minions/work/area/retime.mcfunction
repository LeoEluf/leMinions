# Recalculates the time between actions and keeps the fraction of the current cycle already waited.
scoreboard players operation #area_t_old leMinions.temp = @s leMinions.time_action
scoreboard players set #area_has_timer leMinions.temp 0
execute if score @s leMinions.timer matches 1.. run scoreboard players set #area_has_timer leMinions.temp 1
execute if score #area_has_timer leMinions.temp matches 1 run scoreboard players operation #area_timer leMinions.temp = @s leMinions.timer
function le_minions:minions/ui/action/upgrades/fuel/update_time_action
execute unless score #area_has_timer leMinions.temp matches 1 run return 0
execute unless score #area_t_old leMinions.temp matches 1.. run return 0
scoreboard players operation #area_timer leMinions.temp *= @s leMinions.time_action
scoreboard players operation #area_timer leMinions.temp /= #area_t_old leMinions.temp
scoreboard players operation @s leMinions.timer = #area_timer leMinions.temp
