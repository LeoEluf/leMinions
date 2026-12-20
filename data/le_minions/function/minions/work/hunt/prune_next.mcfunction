execute unless data storage le_minions:stats hunt_list[0] run return 0
function le_minions:minions/work/hunt/prune_one with storage le_minions:stats hunt_list[0]
data remove storage le_minions:stats hunt_list[0]
function le_minions:minions/work/hunt/prune_next
