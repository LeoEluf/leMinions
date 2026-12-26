# Executor: minion marker that is turned on. One status line, in the order the old head lore used.
execute if data entity @s data.leMinions.display.storage_full run return run data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§c✖ Stopped: storage full'
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.display.space run return run data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§e◐ Waiting for water'
execute if data entity @s data.leMinions.display.space run return run data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§e◐ Waiting for work space'
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/ui/pages/root/models/power/status_wait with entity @s data.leMinions.display.tree_wait
execute unless entity @s[tag=leMinions.working] run return run data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§c✖ Paused'
data modify storage le_minions:ui mask[{Slot:5b}].components."minecraft:lore" append value '§a✔ Working'
