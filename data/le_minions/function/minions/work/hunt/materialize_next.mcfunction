execute unless data storage le_minions:stats hunt_show[0] run return 0
data modify storage le_minions:stats hunt_e set from storage le_minions:stats hunt_show[0]
data remove storage le_minions:stats hunt_show[0]
function le_minions:minions/work/hunt/show
function le_minions:minions/work/hunt/materialize_next
