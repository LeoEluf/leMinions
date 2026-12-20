# The primary product comes first; wheat seeds come second when present.
data modify storage le_minions:ui stock_display set value {slots:[7,16,25],entries:[],remaining:[]}
data modify storage le_minions:ui stock_display.remaining set from entity @s data.leMinions.stock
data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.item
function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
# Keep configured secondary products and seeds in a stable order. Wood minions show their saplings second.
execute if data entity @s data.leMinions{type:"4"} if data entity @s data.leMinions.stats.sapling run data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.sapling
execute if data entity @s data.leMinions{type:"4"} if data entity @s data.leMinions.stats.sapling run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
execute if data entity @s data.leMinions.stats.secondary_item run data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.secondary_item
execute if data entity @s data.leMinions.stats.secondary_item run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
execute if data entity @s data.leMinions.stats.seed_item run data modify storage le_minions:ui stock_display.item set from entity @s data.leMinions.stats.seed_item
execute if data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run data modify storage le_minions:ui stock_display.item set value "wheat_seeds"
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/items_display/primary with storage le_minions:ui stock_display
function le_minions:minions/ui/pages/root/models/items_display/remaining
# Upgrade: Pantry takes its pinned products out of the automatic order.
data remove storage le_minions:ui pantry_edit
execute if function le_minions:minions/upgrades/effects/pantry/active run function le_minions:minions/ui/pantry/apply
function le_minions:minions/ui/pages/root/models/items_display/loop
# Three slots are always shown. More types than that: slot 17 lists the rest; fewer: the free ones say so.
execute if data storage le_minions:ui stock_display.entries[0] run function le_minions:minions/ui/pages/root/models/items_display/more
execute if function le_minions:minions/upgrades/effects/pantry/active run function le_minions:minions/ui/pantry/empty
function le_minions:minions/ui/pages/root/models/items_display/empty
data remove storage le_minions:ui stock_display
