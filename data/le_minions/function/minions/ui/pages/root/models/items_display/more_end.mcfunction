# Arguments: next (type chosen by a click) and take.
$data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:custom_data".leMinions.cmd set value 'function le_minions:minions/ui/action/more_select {id:"$(next)"}'
data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value " "
data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value [{text:"▶ ",color:"yellow",italic:false},{text:"Click: cycle items",color:"gray"}]
$data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value [{text:"▶ ",color:"yellow",italic:false},{text:"Right-click: take $(take)",color:"gray"}]
data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value [{text:"▶ ",color:"yellow",italic:false},{text:"Shift-click: take all of it",color:"gray"}]
