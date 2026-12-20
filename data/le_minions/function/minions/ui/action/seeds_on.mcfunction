execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_on
data remove entity @s data.leMinions.ignore_seeds
scoreboard players reset @s leMinions.capacity
tag @s add leMinions.ui_dirty
return 1
