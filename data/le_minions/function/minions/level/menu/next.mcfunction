$data modify storage le_minions:ui head_item.components.item_name set value '§b$(name) Minion §6★$(level)'
execute unless data entity @s data.leMinions.ui{help:1b} run data modify storage le_minions:ui head_item.components.lore append value ' '
$execute unless data entity @s data.leMinions.ui{help:1b} run data modify storage le_minions:ui head_item.components.lore append value '§6★ $(title) §8· §f$(xp) / $(next) XP'
$execute unless data entity @s data.leMinions.ui{help:1b} run data modify storage le_minions:ui head_item.components.lore append value '§7▸ Lv $(next_level): §a$(benefit)'
