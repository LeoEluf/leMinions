# Arguments: the marker's tree cycle. The current tree stays where it was registered.
$data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Current tree: §f$(dir) §7side.'
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7New side after this cycle.'
