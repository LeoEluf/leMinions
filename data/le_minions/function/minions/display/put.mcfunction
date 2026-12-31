# Executor: the text display.
data modify entity @s text set from storage le_minions:stats disp.out
scoreboard players operation @s leMinions.timer = #disp_time leMinions.temp
execute if score #disp_time leMinions.temp matches ..0 run scoreboard players reset @s leMinions.timer
