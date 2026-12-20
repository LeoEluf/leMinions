data modify storage le_minions:ui stock_queue set from entity @s data.leMinions.stock
execute unless data storage le_minions:ui stock_queue[0] as @p[tag=this_player] at @s run function le_minions:sound/deny
execute if data storage le_minions:ui stock_queue[0] as @p[tag=this_player] at @s run function le_minions:sound/collect_all
function le_minions:minions/ui/action/collect_all/give
