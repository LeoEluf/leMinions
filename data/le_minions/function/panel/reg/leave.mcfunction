# Executor: minion marker being picked up.
execute store result storage le_minions:panel rm.id int 1 run scoreboard players get @s leMinions.id
function le_minions:panel/reg/remove with storage le_minions:panel rm
