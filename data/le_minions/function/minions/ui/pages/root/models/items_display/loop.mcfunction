# pages/root/models/items_display/loop.mcfunction
execute unless data storage le_minions:ui stock_display.entries[0] run return 0
execute unless data storage le_minions:ui stock_display.slots[0] run return 0

data modify storage le_minions:ui stock_icon set from storage le_minions:ui stock_display.entries[0]
data modify storage le_minions:ui stock_icon.slot set from storage le_minions:ui stock_display.slots[0]
function le_minions:minions/ui/pages/root/models/items_display/draw
execute if data storage le_minions:ui pantry_edit run function le_minions:minions/ui/pantry/edit_icon with storage le_minions:ui stock_icon

data remove storage le_minions:ui stock_display.entries[0]
data remove storage le_minions:ui stock_display.slots[0]
function le_minions:minions/ui/pages/root/models/items_display/loop