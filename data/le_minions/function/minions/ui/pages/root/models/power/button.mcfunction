# Executor: minion marker building the root mask. Slot 5, next to the minion head (slot 4).
# The status lines that used to sit in the head lore are shown here.
execute unless entity @s[tag=leMinions.power_off] run data modify storage le_minions:ui mask[{Slot:5b}] set value {Slot:5b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:lime_dye","minecraft:item_name":'§a● Minion: ON',"minecraft:lore":[],"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/toggle_power"}}}}
execute if entity @s[tag=leMinions.power_off] run data modify storage le_minions:ui mask[{Slot:5b}] set value {Slot:5b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:red_dye","minecraft:item_name":'§c○ Minion: OFF',"minecraft:lore":[],"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/toggle_power"}}}}

execute if entity @s[tag=leMinions.bulk_off] unless data entity @s data.leMinions{power_off:1b} run return run function le_minions:panel/button_paused
execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/ui/pages/root/models/power/off_lore
function le_minions:minions/ui/pages/root/models/power/status
execute if data entity @s data.leMinions.rare_events run function le_minions:minions/ui/pages/root/models/power/events with entity @s data.leMinions
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§7Turning it off stops work,'
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§7growth, export and sounds.'
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§7The menu and pickup still work.'
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§e▶ §7Click: turn off'
