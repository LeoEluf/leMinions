# Walks a copy of the registry and fills the #n_* counters.
scoreboard players set #n_all leMinions.temp 0
scoreboard players set #n_work leMinions.temp 0
scoreboard players set #n_paused leMinions.temp 0
scoreboard players set #n_full leMinions.temp 0
scoreboard players set #n_blk leMinions.temp 0
scoreboard players set #n_xp leMinions.temp 0
scoreboard players set #n_far leMinions.temp 0
data modify storage le_minions:panel walk set value []
data modify storage le_minions:panel walk set from storage le_minions:registry list
function le_minions:panel/count_next
