# Arguments: slot (key in data.leMinions.ui.upgrades) and pos (barrel slot that shows it).
$data modify storage le_minions:ui upgrade_icon set from entity @s data.leMinions.ui.upgrades.$(slot)
$data modify storage le_minions:ui upgrade_icon merge value {slot:"$(slot)",pos:"$(pos)"}
function le_minions:minions/ui/pages/root/models/upgrades/storage/item with storage le_minions:ui upgrade_icon
data remove storage le_minions:ui upgrade_icon
