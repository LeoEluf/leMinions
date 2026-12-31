$data modify storage le_minions:ui head_item.components.item_name set value '§b$(name) Minion §6★$(level)'
data modify storage le_minions:ui head_item.components.lore append value ' '
$data modify storage le_minions:ui head_item.components.lore append value '§6★ $(title) §8· §f$(xp) / $(next) XP'
$data modify storage le_minions:ui head_item.components.lore append value '§7▸ Lv $(next_level): §a$(benefit) §7and a bonus'
