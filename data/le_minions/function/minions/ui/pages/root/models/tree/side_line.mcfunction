# Arguments: side (value of wood.dir) and name (shown). One option per line, in click order; » marks the chosen one.
$data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value {text:"",italic:false,extra:[{text:"   "},{text:"$(name)",color:"gray"},{text:""}]}
$execute if data entity @s data.leMinions.wood{dir:"$(side)"} run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore"[-1].extra[0] set value {text:"» ",color:"yellow"}
$execute if data entity @s data.leMinions.wood{dir:"$(side)"} run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore"[-1].extra[1].color set value "yellow"
