
#check for upgrade
$execute unless data storage le_minions:stats upgrades.fuel."$(id)" as @p[tag=this_player] at @s run return run function le_minions:sound/deny

#sound
execute as @p[tag=this_player] at @s run function le_minions:sound/upgrade_fuel

#update efficiency and time action
$function le_minions:minions/ui/action/upgrades/fuel/update_efficiency {path: "storage le_minions:stats upgrades.fuel.\"$(id)\".efficiency", op: "+"}
function le_minions:minions/ui/action/upgrades/fuel/update_time_action

#update ui
$data modify entity @s data.leMinions.ui.upgrades.$(slot) set value {id: "$(id)", slot: $(slot)}
$data modify entity @s data.leMinions.ui.upgrades.$(slot) merge from storage le_minions:stats upgrades.fuel."$(id)"

#update count and adjust return
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack set from block ~ ~ ~ Items[{Slot:$(pos)b}]
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack.count set value 1
$function le_minions:minions/ui/action/upgrades/update_return_item {pos: "$(pos)", count: "$(count)"}
tag @s add leMinions.ui_dirty
advancement grant @a[tag=this_player,limit=1] only le_minions:progress/faster_pace
