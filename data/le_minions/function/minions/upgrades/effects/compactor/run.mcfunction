# Executor: minion marker. Converts every complete group in the stock. One pass over the closed list.
data modify storage le_minions:stats compact_queue set from storage le_minions:stats compact
function le_minions:minions/upgrades/effects/compactor/next
