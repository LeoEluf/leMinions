# Arguments: data.leMinions.display.tree_wait (text of the paused wood step).
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§e◐ Waiting:'
$data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '$(text)'
