execute unless data storage le_minions:panel walk[0] run return 0
data modify storage le_minions:panel row set from storage le_minions:panel walk[0]
data remove storage le_minions:panel walk[0]
function le_minions:panel/reg/eval
function le_minions:panel/diag/match
execute if score #m leMinions.temp matches 1 run scoreboard players add #total_m leMinions.temp 1
execute if score #m leMinions.temp matches 1 if score #prob leMinions.temp matches 1 run data modify storage le_minions:panel hit_p append from storage le_minions:panel row
execute if score #m leMinions.temp matches 1 if score #prob leMinions.temp matches 0 run data modify storage le_minions:panel hit_o append from storage le_minions:panel row
function le_minions:panel/diag/next
