# Right click on Collect All: up to one stack of each product.
data modify storage le_minions:ui stock_queue set from entity @s data.leMinions.stock
execute unless data storage le_minions:ui stock_queue[0] run return run execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/collect_all
function le_minions:minions/ui/action/collect_all/one_each_next
