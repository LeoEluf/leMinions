# Executor: a text display with a temporary message.
scoreboard players remove @s leMinions.timer 1
execute if score @s leMinions.timer matches 1.. run return 0
scoreboard players reset @s leMinions.timer
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
data modify entity @s text set value ""
execute at @s as @e[type=marker,tag=leMinions.minion,distance=..2] if score @s leMinions.id = #minion_id leMinions.temp run function le_minions:minions/display/state
