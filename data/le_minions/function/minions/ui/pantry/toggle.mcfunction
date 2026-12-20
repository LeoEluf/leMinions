execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_on
tag @s add leMinions.ui_dirty
execute unless function le_minions:minions/upgrades/effects/pantry/active run return 0
execute if data entity @s data.leMinions.ui{pantry_edit:1b} run return run data remove entity @s data.leMinions.ui.pantry_edit
data modify entity @s data.leMinions.ui.pantry_edit set value 1b
