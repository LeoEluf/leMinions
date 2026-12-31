# Arguments: name, text. » marks the chosen one, by name: options never repeat.
$data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value {text:"",italic:false,extra:[{text:"   "},{text:"$(name)",color:"gray"},{text:": $(text)",color:"dark_gray"}]}
$execute unless data storage le_minions:ui perk_show{name:"$(name)"} run return 0
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore"[-1].extra[0] set value {text:"» ",color:"yellow"}
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore"[-1].extra[1].color set value "yellow"
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore"[-1].extra[2].color set value "white"
