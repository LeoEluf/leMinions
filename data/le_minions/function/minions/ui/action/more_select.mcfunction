# Argument: id of the hidden product that slot 17 points to.
$data modify entity @s data.leMinions.ui.more_sel set value "$(id)"
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_on
