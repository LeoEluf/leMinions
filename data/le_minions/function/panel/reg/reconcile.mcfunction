# Drops entries whose marker is gone (removed by command): only judged with a player close to the position, so the
# entities of that chunk are certainly loaded. Nothing is ever force-loaded.
execute unless data storage le_minions:panel walk[0] run return 0
data modify storage le_minions:panel row set from storage le_minions:panel walk[0]
data remove storage le_minions:panel walk[0]
execute if data storage le_minions:panel row{live:0b} run function le_minions:panel/reg/check with storage le_minions:panel row
function le_minions:panel/reg/reconcile
