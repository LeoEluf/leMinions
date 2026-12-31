# Executor: minion marker. Argument: id of the action (pickup). The same button turns at once into its confirmation, with no
# time limit; any other button or closing the barrel cancels it. State: data.leMinions.ui.confirm + tag leMinions.confirming.
$data modify entity @s data.leMinions.ui.confirm set value "$(id)"
tag @s add leMinions.confirming
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_on
