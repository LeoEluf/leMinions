function le_minions:minions/work/hunt/count
execute if score #hunt_count leMinions.temp <= #hunt_max leMinions.temp run return 0
data modify storage le_minions:stats hunt_k set value {}
data modify storage le_minions:stats hunt_k.n set from entity @s data.leMinions.hunt.mobs[-1].n
function le_minions:minions/work/hunt/drop with storage le_minions:stats hunt_k
function le_minions:minions/work/hunt/trim
