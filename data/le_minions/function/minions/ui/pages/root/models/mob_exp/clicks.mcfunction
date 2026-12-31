# Arguments: n (stored XP) and half.
$data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§e▶ §7Click: take all ($(n))'
# With one point there is no half.
execute if score #exp_bank leMinions.temp matches 2.. run data modify storage le_minions:ui mask[{Slot:23b}].count set value 3
$execute if score #exp_bank leMinions.temp matches 2.. run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§e▶ §7Right-click: take half ($(half))'
