# Arguments: side (key in data.leMinions.trees) and name (shown).
$execute unless data entity @s data.leMinions.trees.$(side) run return run data modify storage le_minions:ui mask[{Slot:13b}].components."minecraft:lore" append value '§7$(name): §fwaiting to plant'
$execute if data entity @s data.leMinions.trees.$(side){state:"sapling"} run return run data modify storage le_minions:ui mask[{Slot:13b}].components."minecraft:lore" append value '§7$(name): §fsapling growing'
$data modify storage le_minions:ui mask[{Slot:13b}].components."minecraft:lore" append value '§7$(name): §fharvesting logs'
