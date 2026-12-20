# Removes mobs above the limit, newest first. A mob whose loot is already rolled and waiting for room is kept.
function le_minions:minions/work/hunt/count
execute if score #hunt_count leMinions.temp <= #hunt_max leMinions.temp run return 0
data modify storage le_minions:stats hunt_trim set from entity @s data.leMinions.hunt.mobs
execute unless function le_minions:minions/work/hunt/trim_pick run return 0
function le_minions:minions/work/hunt/drop with storage le_minions:stats hunt_k
function le_minions:minions/work/hunt/trim
