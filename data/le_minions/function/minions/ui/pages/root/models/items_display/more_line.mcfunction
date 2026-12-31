# Arguments: a stock entry (id, count). Only one of the two translation keys exists; the other shows nothing.
$data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value {text:"",italic:false,color:"gray",extra:[{text:"   "},{translate:"item.minecraft.$(id)",fallback:""},{translate:"block.minecraft.$(id)",fallback:""},{text:": "},{text:"$(count)",color:"white"}]}
$execute if score #more_step leMinions.temp matches 1 run data modify storage le_minions:ui more.next set value "$(id)"
execute if score #more_step leMinions.temp matches 1 run scoreboard players set #more_step leMinions.temp 2
$execute unless data storage le_minions:ui more{id:"$(id)"} run return 0
data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore"[-1].extra[0] set value {text:"» ",color:"yellow"}
data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore"[-1].color set value "yellow"
scoreboard players set #more_step leMinions.temp 1
