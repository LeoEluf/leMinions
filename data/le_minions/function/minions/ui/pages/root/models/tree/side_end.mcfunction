# Click hint at the end of the slot 13 lore; clears the temporary model storage.
data modify storage le_minions:ui mask[{Slot:13b}].components."minecraft:lore" append value ''
data modify storage le_minions:ui mask[{Slot:13b}].components."minecraft:lore" append value '§e▶ §7Click: rotate side'
data remove storage le_minions:ui tree_side
