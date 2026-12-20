# Kills the oldest mob, only with the area full (or with no free cell left), so each mob stays for several steps.
execute unless data entity @s data.leMinions.hunt.mobs[0] run return 0
function le_minions:minions/work/hunt/count
execute if score #hunt_count leMinions.temp < #hunt_max leMinions.temp unless data entity @s data.leMinions.hunt{stuck:1b} run return 0
data modify storage le_minions:stats hunt_k set value {}
data modify storage le_minions:stats hunt_k.n set from entity @s data.leMinions.hunt.mobs[0].n
data modify storage le_minions:stats hunt_e set from entity @s data.leMinions.hunt.mobs[0]
execute if entity @s[tag=leMinions.hunt_body] run function le_minions:minions/work/hunt/swing with storage le_minions:stats hunt_e
function le_minions:minions/work/hunt/kill with storage le_minions:stats hunt_k
