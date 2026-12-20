execute if data entity @s data.leMinions{export_stock:1b} run execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_off
scoreboard players set @s leMinions.xstate 0
tag @s add leMinions.reg_dirty
execute if data entity @s data.leMinions{export_stock:1b} run tag @s remove leMinions.export
execute if data entity @s data.leMinions{export_stock:1b} run return run data remove entity @s data.leMinions.export_stock

execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_on
data modify entity @s data.leMinions.export_stock set value 1b
tag @s add leMinions.export
