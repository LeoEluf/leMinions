# Executor: minion marker without entities. Creates them for every entry of mobs[].
data modify storage le_minions:stats hunt_show set from entity @s data.leMinions.hunt.mobs
tag @s add leMinions.hunt_body
function le_minions:minions/work/hunt/materialize_next
