# Stores one unit of the exact stack on the marker and returns the rest through the input queue.
$data modify entity @s data.leMinions.ui.upgrades.$(slot) set value {slot:$(slot),schema:1}
$data modify entity @s data.leMinions.ui.upgrades.$(slot).id set from storage le_minions:stats varied.def.id
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack set from storage le_minions:stats varied.stack
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack.count set value 1
# Items crafted before a text change take the current name and lore when installed.
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:item_name" set from storage le_minions:stats varied.def.item.components."minecraft:item_name"
$data modify entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:lore" set from storage le_minions:stats varied.def.item.components."minecraft:lore"
execute store result score #varied_count leMinions.temp run data get storage le_minions:stats varied.stack.count 1
execute store result storage le_minions:stats varied.count int 1 run scoreboard players get #varied_count leMinions.temp
function le_minions:minions/ui/action/upgrades/update_return_item with storage le_minions:stats varied
# The compactor also converts the stock already held, which frees room in a full minion.
execute if data storage le_minions:stats varied.def{id:"compactor"} run function le_minions:minions/upgrades/effects/compactor/run
function le_minions:minions/work/fert/sync
# Seeds already held.
execute if entity @s[tag=leMinions.fertilizer] run function le_minions:minions/upgrades/effects/fertilizer/convert
function le_minions:minions/work/area/sync
execute if data entity @s data.leMinions{type:"5"} if data entity @s data.leMinions.hunt{v:2} run function le_minions:minions/work/hunt/retrim
scoreboard players reset @s leMinions.capacity
tag @s remove leMinions.full_alerted
tag @s add leMinions.ui_dirty
advancement grant @a[tag=this_player,limit=1] only le_minions:progress/custom_fit
function le_minions:progress/double_upgrade
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/upgrade_storage
return 1
