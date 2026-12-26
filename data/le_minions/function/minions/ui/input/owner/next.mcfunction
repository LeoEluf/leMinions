# Claims each stack of storage le_minions:ui owner_queue by the icon of its own slot.
execute unless data storage le_minions:ui owner_queue[0] run return 0
execute store result storage le_minions:ui owner.menu_slot int 1 run data get storage le_minions:ui owner_queue[0].Slot
data remove storage le_minions:ui owner_queue[0]
function le_minions:minions/ui/input/owner/slot with storage le_minions:ui owner
function le_minions:minions/ui/input/owner/next
