# Edit mode: clicking a filled product slot changes its pin instead of collecting. Count 3 so a right click always works.
$data remove storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:custom_data".leMinions.scmd
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:custom_data".leMinions merge value {cmd:'function le_minions:minions/ui/pantry/cycle {slot:"$(slot)",shown:"$(id)"}',rcmd:'function le_minions:minions/ui/pantry/cycle_back {slot:"$(slot)"}'}
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].count set value 3
# The first two lines (amount, blank) stay; the hints are replaced.
$data remove storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore"[4]
$data remove storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore"[3]
$data remove storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore"[2]
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore" append value '§e▶ §7Click: cycle products'
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore" append value '§e▶ §7Right-click: previous product'
