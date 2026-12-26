execute unless data storage le_minions:ui owner_queue[0] run return 0
data modify storage le_minions:ui in set value []
data modify storage le_minions:ui in append from storage le_minions:ui owner_queue[0]
data remove storage le_minions:ui owner_queue[0]
execute store result storage le_minions:ui owner.menu_slot int 1 run data get storage le_minions:ui in[0].Slot
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
function le_minions:minions/ui/input/owner/slot with storage le_minions:ui owner
tag @a[tag=leMinions.ui_claim,limit=1] add this_player
function le_minions:minions/ui/input/return
tag @a[tag=this_player] remove this_player
execute if data storage le_minions:ui in[0] run data modify storage le_minions:ui owner_left append from storage le_minions:ui in[0]
function le_minions:minions/ui/input/owner/split_next
