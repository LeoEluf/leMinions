# Create item
$data merge storage le_minions:ui {head_item:{Slot:4b, id:"stick",count:1,components:{"item_model":"player_head","minecraft:custom_data":{leMinions:{empty:1b}},"lore":['$(tag)',' ']}}}
data modify storage le_minions:ui head_item.components.profile set from entity @s data.leMinions.stats.profile
$data modify storage le_minions:ui head_item.components.item_name set value '§b$(name) Minion§r'

# Two views, switched by clicking the head.
execute unless data entity @s data.leMinions.ui{help:1b} run function le_minions:minions/ui/pages/root/models/minion_head/view_stats
execute if data entity @s data.leMinions.ui{help:1b} run function le_minions:minions/ui/pages/root/models/minion_head/view_help with storage le_minions:ui head

# Level block
data modify storage le_minions:ui level_text set value {}
data modify storage le_minions:ui level_text.name set from storage le_minions:ui head.name
function le_minions:minions/level/menu/head

# Click hint and command, always after an empty line
data modify storage le_minions:ui head_item.components.lore append value ' '
execute unless data entity @s data.leMinions.ui{help:1b} run data modify storage le_minions:ui head_item.components.lore append value '§e▶ §7Click: help'
execute if data entity @s data.leMinions.ui{help:1b} run data modify storage le_minions:ui head_item.components.lore append value '§e▶ §7Click: stats'
data modify storage le_minions:ui head_item.components."minecraft:custom_data".leMinions.cmd set value "function le_minions:minions/ui/action/toggle_help"

# Set item
data modify storage le_minions:ui mask[{Slot:4b}] set from storage le_minions:ui head_item

# Clean up
data remove storage le_minions:ui head
data remove storage le_minions:ui head_item
scoreboard players reset #time_action leMinions.temp
