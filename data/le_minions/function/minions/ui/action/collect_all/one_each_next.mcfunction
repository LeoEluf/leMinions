execute unless data storage le_minions:ui stock_queue[0] run return 0
data modify storage le_minions:ui stock_batch set from storage le_minions:ui stock_queue[0]
data remove storage le_minions:ui stock_queue[0]
function le_minions:minions/ui/action/collect_all/one_each_take with storage le_minions:ui stock_batch
function le_minions:minions/ui/action/collect_all/one_each_next
