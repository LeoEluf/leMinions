execute unless data storage le_minions:stats loot_queue[0] run return 0
data modify storage le_minions:stats loot_in set value {}
# Stock ids have no "minecraft:" prefix.
data modify storage le_minions:stats loot_in.id set string storage le_minions:stats loot_queue[0].id 10
execute store result storage le_minions:stats loot_in.delta int 1 run data get storage le_minions:stats loot_queue[0].count 1
function le_minions:minions/storage/change with storage le_minions:stats loot_in
data remove storage le_minions:stats loot_queue[0]
function le_minions:minions/work/hunt/loot/deposit
