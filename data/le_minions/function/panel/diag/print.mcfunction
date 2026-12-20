# Skips the earlier pages and prints up to six rows.
execute unless data storage le_minions:panel walk[0] run return 0
execute if score #left leMinions.temp matches ..0 run return 0
data modify storage le_minions:panel row set from storage le_minions:panel walk[0]
data remove storage le_minions:panel walk[0]
execute if score #skip leMinions.temp matches 1.. run return run function le_minions:panel/diag/skip
function le_minions:panel/diag/take
function le_minions:panel/diag/print
