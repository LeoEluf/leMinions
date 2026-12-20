# Executor: minion marker, at it. Entities for the entry in storage hunt_e.
data modify storage le_minions:stats hunt_a set from entity @s data.leMinions.stats
data modify storage le_minions:stats hunt_a merge from storage le_minions:stats hunt_e
function le_minions:minions/work/hunt/show_at with storage le_minions:stats hunt_a
