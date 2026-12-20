$data modify storage le_minions:stats upgrades.item set from block ~ ~ ~ Items[{Slot:$(pos)b}]
$data modify storage le_minions:stats upgrades.item.slot set value $(slot)
$data modify storage le_minions:stats upgrades.item.pos set value $(pos)
$execute if items block ~ ~ ~ container.$(pos) #minecraft:shulker_boxes run function le_minions:minions/ui/action/upgrades/storage/shulker_box {pos:"$(pos)"}
function le_minions:minions/ui/action/upgrades/storage/replace_checked with storage le_minions:stats upgrades.item
