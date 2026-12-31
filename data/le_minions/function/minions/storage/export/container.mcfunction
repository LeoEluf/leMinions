# Executor: minion marker, positioned at one container of 27 slots. Sets #exported to 1 when a stack was moved.
data modify storage le_minions:stats export_queue set from entity @s data.leMinions.stock
execute if entity @s[tag=leMinions.fertilizer] run function le_minions:minions/upgrades/effects/fertilizer/hold
# One read per container; inspect uses this copy. At most one insertion happens per cycle, so it stays current.
data modify storage le_minions:stats export_chest set value []
data modify storage le_minions:stats export_chest set from block ~ ~ ~ Items
function le_minions:minions/storage/export/product
data remove storage le_minions:stats export_chest
data remove storage le_minions:stats export_queue
