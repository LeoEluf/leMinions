# Argument: part (hat or tool). Shows the name of the worn item, in green italics.
data modify storage le_minions:ui look set value {id:""}
$data modify storage le_minions:ui look.id set string entity @s data.leMinions.look.$(part).id 10
function le_minions:minions/ui/pages/root/models/look/item_name with storage le_minions:ui look
$execute if data entity @s data.leMinions.look.$(part).components."minecraft:custom_name" run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2].extra set value [""]
$execute if data entity @s data.leMinions.look.$(part).components."minecraft:custom_name" run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2].extra[0] set from entity @s data.leMinions.look.$(part).components."minecraft:custom_name"
data remove storage le_minions:ui look
