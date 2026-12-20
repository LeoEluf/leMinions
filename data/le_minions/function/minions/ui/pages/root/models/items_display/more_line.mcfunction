# Arguments: a stock entry (id, count). Only one of the two translation keys exists; the other shows nothing.
$data modify storage le_minions:ui mask[{Slot:17b}].components."minecraft:lore" append value [{translate:"item.minecraft.$(id)",fallback:"",color:"gray",italic:false},{translate:"block.minecraft.$(id)",fallback:""},{text:": "},{text:"$(count)",color:"white"}]
