# Executor: minion marker building the root mask. Slot 12: place a dye, hat or tool to change how the minion looks.
data modify storage le_minions:ui mask[{Slot:12b}] set value {Slot:12b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:leather_chestplate","minecraft:item_name":'§d✂ Appearance',"minecraft:lore":['§7Changes only how it looks.',' '],"minecraft:custom_data":{leMinions:{cmd:"function le_minions:minions/look/reset"}}}}
execute if data entity @s data.leMinions.look.color run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:dyed_color" set from entity @s data.leMinions.look.color
data modify storage le_minions:ui look set value {dye:"Default"}
data modify storage le_minions:ui look.dye set from entity @s data.leMinions.look.dye
function le_minions:minions/ui/pages/root/models/look/clothes with storage le_minions:ui look
data remove storage le_minions:ui look
execute unless data entity @s data.leMinions.look.hat run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value '§7Head: §fDefault'
execute if data entity @s data.leMinions.look.hat run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value '§7Head: §aCustom'
execute unless data entity @s data.leMinions.look.tool run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value '§7Hand: §fDefault'
execute if data entity @s data.leMinions.look.tool run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value '§7Hand: §aCustom'
data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value '§e▶ §7Place: dye, hat or tool'
execute if data entity @s data.leMinions.look run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value ' '
execute if data entity @s data.leMinions.look run data modify storage le_minions:ui mask[{Slot:12b}].components."minecraft:lore" append value '§e▶ §7Click: default look'
