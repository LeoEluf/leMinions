# Create item
$data merge storage le_minions:ui {head_item:{Slot:4b, id:"stick",count:1,components:{"item_model":"player_head","minecraft:custom_data":{leMinions:{empty:1b}},"lore":['$(tag)']}}}
data modify storage le_minions:ui head_item.components.profile set from entity @s data.leMinions.stats.profile
$data modify storage le_minions:ui head_item.components.item_name set value '§b$(name) Minion§r'

# One page: state, placement help, then the numbers.
function le_minions:minions/ui/pages/root/models/power/state
data modify storage le_minions:ui head_item.components.lore append value ' '
function le_minions:minions/ui/pages/root/models/minion_head/view_help with storage le_minions:ui head
data modify storage le_minions:ui head_item.components.lore append value ' '
function le_minions:minions/ui/pages/root/models/minion_head/view_stats
execute if data entity @s data.leMinions.rare_events run function le_minions:minions/ui/pages/root/models/power/events with entity @s data.leMinions

# Level block
data modify storage le_minions:ui level_text set value {}
data modify storage le_minions:ui level_text.name set from storage le_minions:ui head.name
function le_minions:minions/level/menu/head

execute if data entity @s data.leMinions.perks[{src:"m4"}] run function le_minions:minions/ui/pages/root/models/minion_head/frame

function le_minions:minions/ui/pages/root/models/power/click

# Set item
data modify storage le_minions:ui mask[{Slot:4b}] set from storage le_minions:ui head_item

# Clean up
data remove storage le_minions:ui head
data remove storage le_minions:ui head_item
scoreboard players reset #time_action leMinions.temp
