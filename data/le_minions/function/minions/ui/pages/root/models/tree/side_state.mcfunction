# All-positions mode. Argument: side (key in data.leMinions.trees). State of that tree, next to its option.
$execute unless data entity @s data.leMinions.trees.$(side) run return run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore"[-1].extra[2] set value {text:": waiting to plant",color:"dark_gray"}
$execute if data entity @s data.leMinions.trees.$(side){state:"sapling"} run return run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore"[-1].extra[2] set value {text:": sapling growing",color:"dark_gray"}
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore"[-1].extra[2] set value {text:": harvesting logs",color:"dark_gray"}
