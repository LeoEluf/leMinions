execute unless data storage le_minions:stats hunt_trim[0] run return fail
data modify storage le_minions:stats hunt_k set value {}
data modify storage le_minions:stats hunt_k.n set from storage le_minions:stats hunt_trim[-1].n
execute unless data storage le_minions:stats hunt_trim[-1].loot run return 1
data remove storage le_minions:stats hunt_trim[-1]
return run function le_minions:minions/work/hunt/trim_pick
