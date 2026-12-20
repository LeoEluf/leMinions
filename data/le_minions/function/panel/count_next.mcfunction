execute unless data storage le_minions:panel walk[0] run return 0
data modify storage le_minions:panel row set from storage le_minions:panel walk[0]
data remove storage le_minions:panel walk[0]
function le_minions:panel/reg/eval
scoreboard players add #n_all leMinions.temp 1
execute if score #st leMinions.temp matches 1 run scoreboard players add #n_work leMinions.temp 1
execute if score #st leMinions.temp matches 2 run scoreboard players add #n_paused leMinions.temp 1
execute if score #st leMinions.temp matches 3 run scoreboard players add #n_full leMinions.temp 1
execute if score #st leMinions.temp matches 4 run scoreboard players add #n_blk leMinions.temp 1
execute if score #xp leMinions.temp matches 1 run scoreboard players add #n_xp leMinions.temp 1
execute if data storage le_minions:panel row{live:0b} run scoreboard players add #n_far leMinions.temp 1
function le_minions:panel/count_next
