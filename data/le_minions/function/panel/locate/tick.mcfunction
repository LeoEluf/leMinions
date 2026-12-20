# Executor: a located minion marker at its position.
scoreboard players remove @s leMinions.loc_ticks 1
execute if score @s leMinions.loc_ticks matches ..0 run return run tag @s remove leMinions.located
scoreboard players operation #phase leMinions.temp = @s leMinions.loc_ticks
scoreboard players operation #phase leMinions.temp %= #10 leMinions.temp
execute unless score #phase leMinions.temp matches 0 run return 0
scoreboard players operation #sel leMinions.temp = @s leMinions.id
execute as @a if score @s leMinions.locate = #sel leMinions.temp run tag @s add leMinions.loc_view
particle minecraft:end_rod ~ ~2.2 ~ 0.05 1.0 0.05 0 12 force @a[tag=leMinions.loc_view]
tag @a remove leMinions.loc_view
