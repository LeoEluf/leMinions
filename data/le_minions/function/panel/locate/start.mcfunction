# Executor: the minion marker to point at. One locate per player; 200 ticks of particles only that player sees.
scoreboard players set #found leMinions.temp 1
tag @s add leMinions.located
scoreboard players set @s leMinions.loc_ticks 200
scoreboard players operation @a[tag=leMinions.locator] leMinions.locate = @s leMinions.id
tellraw @a[tag=leMinions.locator] ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Marked with particles for 10 seconds.","color":"aqua"}]
