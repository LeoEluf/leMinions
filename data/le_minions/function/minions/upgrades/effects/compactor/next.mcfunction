execute unless data storage le_minions:stats compact_queue[0] run return 0
function le_minions:minions/upgrades/effects/compactor/convert with storage le_minions:stats compact_queue[0]
data remove storage le_minions:stats compact_queue[0]
function le_minions:minions/upgrades/effects/compactor/next
