execute unless data storage le_minions:panel walk[0] run return 0
data modify storage le_minions:panel row set from storage le_minions:panel walk[0]
data remove storage le_minions:panel walk[0]
function le_minions:panel/reg/eval
scoreboard players set #in leMinions.temp 0
execute if score #kind leMinions.temp matches 0 run scoreboard players set #in leMinions.temp 1
execute if score #kind leMinions.temp matches 1 if score #fam leMinions.temp = #arg leMinions.temp run scoreboard players set #in leMinions.temp 1
execute if score #kind leMinions.temp matches 2 if data storage le_minions:panel row{hostile:1b} run scoreboard players set #in leMinions.temp 1
execute if score #kind leMinions.temp matches 3 if data storage le_minions:panel row{export:1b} run scoreboard players set #in leMinions.temp 1
execute if score #in leMinions.temp matches 1 if data storage le_minions:panel row{live:1b} run scoreboard players add #in_live leMinions.temp 1
execute if score #in leMinions.temp matches 1 if data storage le_minions:panel row{live:0b} run scoreboard players add #in_far leMinions.temp 1
execute if score #in leMinions.temp matches 1 if score #st leMinions.temp matches 2 run scoreboard players add #in_paused leMinions.temp 1
function le_minions:panel/bulk/scope_next
