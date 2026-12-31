# Arguments: data.leMinions.display.tree_wait (text of the paused wood step).
data modify storage le_minions:ui head_item.components.lore append value '§a● ON §8· §eWaiting:'
$data modify storage le_minions:ui head_item.components.lore append value '$(text)'
