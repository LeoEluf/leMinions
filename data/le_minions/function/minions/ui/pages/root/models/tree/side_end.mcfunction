# Click hint at the end of the slot 23 lore; clears the temporary model storage.
execute unless score #tree_all leMinions.temp matches 1 run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§e▶ §7Click: cycle options'
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§e▶ §7Right-click: previous option'
data remove storage le_minions:ui tree_side
