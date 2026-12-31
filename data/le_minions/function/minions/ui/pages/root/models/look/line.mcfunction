# Arguments: n (option number), label. One option per line; » marks the chosen one. extra[2] is the value.
$data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value {text:"",italic:false,extra:[{text:"   "},{text:"$(label): ",color:"gray"},{text:"Default",color:"white"}]}
$execute if score #look_part leMinions.temp matches $(n) run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[0] set value {text:"» ",color:"yellow"}
$execute if score #look_part leMinions.temp matches $(n) run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[1].color set value "yellow"
