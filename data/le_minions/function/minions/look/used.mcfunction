# Executor: minion marker, positioned at the barrel. Takes one unit of the stack in slot 12 and redraws the minion.
data modify storage le_minions:stats look.take set value {pos:12}
data modify storage le_minions:stats look.take.count set from storage le_minions:stats look.stack.count
function le_minions:minions/ui/action/upgrades/update_return_item with storage le_minions:stats look.take
data remove storage le_minions:stats look
execute at @s run function le_minions:minions/look/apply
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/look
return 1
