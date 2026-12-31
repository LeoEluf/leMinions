# Left click on slot 14: marks the next option.
execute unless data entity @s data.leMinions.offer.opts[0] run return fail
execute store result score #of_n leMinions.temp run data get entity @s data.leMinions.offer.opts
execute store result score #of_i leMinions.temp run data get entity @s data.leMinions.offer.i
scoreboard players add #of_i leMinions.temp 1
execute if score #of_i leMinions.temp >= #of_n leMinions.temp run scoreboard players set #of_i leMinions.temp 0
execute store result entity @s data.leMinions.offer.i int 1 run scoreboard players get #of_i leMinions.temp
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_on
