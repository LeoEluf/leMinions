# One lore line per hidden type.
execute unless data storage le_minions:ui stock_display.entries[0] run return 0
function le_minions:minions/ui/pages/root/models/items_display/more_line with storage le_minions:ui stock_display.entries[0]
data remove storage le_minions:ui stock_display.entries[0]
function le_minions:minions/ui/pages/root/models/items_display/more_lines
