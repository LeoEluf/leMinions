# Executor: minion marker, after limit and shape. Drops (no reward) mobs outside the area, without room any more
# (a block was placed, the ground removed) or above the limit (area upgrade removed).
data modify storage le_minions:stats hunt_list set from entity @s data.leMinions.hunt.mobs
function le_minions:minions/work/hunt/prune_next
function le_minions:minions/work/hunt/trim
