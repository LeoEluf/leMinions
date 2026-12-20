# Snapshot the loaded minions; entries not seen now keep their last known data (live:0b).
execute if data storage le_minions:registry list[0] run data modify storage le_minions:registry list[].live set value 0b
execute as @e[type=marker,tag=leMinions.minion] at @s run function le_minions:panel/reg/upsert
data modify storage le_minions:panel walk set value []
data modify storage le_minions:panel walk append from storage le_minions:registry list[{live:0b}]
function le_minions:panel/reg/reconcile
