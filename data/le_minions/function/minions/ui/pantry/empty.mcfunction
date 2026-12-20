execute unless data storage le_minions:ui stock_display.slots[0] run return 0
data modify storage le_minions:ui free_slot set value {}
data modify storage le_minions:ui free_slot.slot set from storage le_minions:ui stock_display.slots[0]
function le_minions:minions/ui/pantry/empty_item with storage le_minions:ui free_slot
data remove storage le_minions:ui stock_display.slots[0]
function le_minions:minions/ui/pantry/empty
