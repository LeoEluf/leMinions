$data modify storage le_minions:stats upgrades.item set from block ~ ~ ~ Items[{Slot:$(pos)b}]
$data modify storage le_minions:stats upgrades.item.slot set value $(slot)
$data modify storage le_minions:stats upgrades.item.pos set value $(pos)
function le_minions:minions/ui/action/upgrades/fuel/insert with storage le_minions:stats upgrades.item
