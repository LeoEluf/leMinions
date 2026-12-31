# Menu click on an installed varied upgrade. Gives the original stack back before clearing the slot.
scoreboard players set #delivery_result leMinions.temp 0
$execute store result score #delivery_result leMinions.temp run function le_minions:minions/ui/action/upgrades/return_upgrade {slot:"$(slot)"}
execute unless score #delivery_result leMinions.temp matches 1.. run return fail
$data remove entity @s data.leMinions.ui.upgrades.$(slot)
function le_minions:minions/work/fert/sync
function le_minions:minions/work/area/sync
execute if data entity @s data.leMinions{type:"5"} if data entity @s data.leMinions.hunt{v:2} run function le_minions:minions/work/hunt/retrim
execute unless function le_minions:minions/upgrades/effects/pantry/active run data remove entity @s data.leMinions.ui.pantry_edit
scoreboard players reset @s leMinions.capacity
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/upgrade_remove
return 1
