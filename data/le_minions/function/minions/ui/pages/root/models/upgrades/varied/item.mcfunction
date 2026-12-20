$data modify storage le_minions:ui mask[{Slot:$(pos)b}] set value {Slot:$(pos)b,id:"minecraft:stick",components:{"minecraft:custom_data":{leMinions:{cmd:"function le_minions:minions/ui/action/upgrades/varied/remove {slot:\"$(slot)\"}"}},"minecraft:lore":[],"minecraft:enchantment_glint_override":true}}
$data modify storage le_minions:ui mask[{Slot:$(pos)b}].components."minecraft:item_model" set from entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:item_model"
$data modify storage le_minions:ui mask[{Slot:$(pos)b}].components."minecraft:item_name" set from entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:item_name"
$data modify storage le_minions:ui mask[{Slot:$(pos)b}].components."minecraft:lore" set from entity @s data.leMinions.ui.upgrades.$(slot).stack.components."minecraft:lore"
$data modify storage le_minions:ui mask[{Slot:$(pos)b}].components."minecraft:lore" append value ' '
$data modify storage le_minions:ui mask[{Slot:$(pos)b}].components."minecraft:lore" append value '§8✔ Equipped'
$data modify storage le_minions:ui mask[{Slot:$(pos)b}].components."minecraft:lore" append value '§e▶ §7Click: remove'
