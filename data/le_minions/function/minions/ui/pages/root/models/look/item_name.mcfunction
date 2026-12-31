# Argument: id without "minecraft:". Only one of the two translation keys exists; the other shows nothing.
$data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2] set value {text:"",color:"green",italic:true,extra:[{translate:"item.minecraft.$(id)",fallback:""},{translate:"block.minecraft.$(id)",fallback:""}]}
