# Executor: minion marker. Head click: switches between the stats and help views.
execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_on
tag @s add leMinions.ui_dirty
execute if data entity @s data.leMinions.ui{help:1b} run return run data remove entity @s data.leMinions.ui.help
data modify entity @s data.leMinions.ui.help set value 1b
