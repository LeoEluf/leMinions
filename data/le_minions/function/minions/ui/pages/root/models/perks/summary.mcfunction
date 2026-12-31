# Nothing to choose: the earned bonuses, without any click.
data modify storage le_minions:ui mask[{Slot:14b}] set value {Slot:14b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:totem_of_undying","minecraft:item_name":"§6★ Bonuses","minecraft:lore":[],"minecraft:custom_data":{leMinions:{empty:1b}}}}
execute unless data entity @s data.leMinions.perks[0] run data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value '§7None yet.'
data modify storage le_minions:ui perk_opts set value []
data modify storage le_minions:ui perk_opts set from entity @s data.leMinions.perks
function le_minions:minions/ui/pages/root/models/perks/earned
data remove storage le_minions:ui perk_opts
data remove storage le_minions:ui perk
execute if score #ms_goal leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/perks/goal
execute if data entity @s data.leMinions{level:5} run return 1
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value '§7Choose one at the next level.'
