# Edit mode: clicking a filled product slot changes its pin instead of collecting.
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:custom_data".leMinions.cmd set value 'function le_minions:minions/ui/pantry/cycle {slot:"$(slot)",shown:"$(id)"}'
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore"[-1] set value '§e▶ §7Click: change pin'
