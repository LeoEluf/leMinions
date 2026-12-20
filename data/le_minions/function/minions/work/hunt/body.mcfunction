# Executor: mob minion marker, once every 8 ticks on its own phase. Physical mode = entities exist for mobs[].
# Simulation = none; steps and rewards are the same, so switching never spawns, resets or pays.
execute unless function le_minions:minions/work/hunt/loaded run return 0
execute unless data entity @s data.leMinions.hunt{v:2} run function le_minions:minions/work/hunt/init
scoreboard players set #hunt_want leMinions.temp 0
execute if entity @s[tag=!leMinions.power_off,tag=!leMinions.minion_setup] run function le_minions:minions/work/hunt/near
execute if score #hunt_want leMinions.temp matches 0 if entity @s[tag=leMinions.hunt_body] run return run function le_minions:minions/work/hunt/despawn
execute if score #hunt_want leMinions.temp matches 0 run return 0
execute unless entity @s[tag=leMinions.hunt_body] run return run function le_minions:minions/work/hunt/materialize
function le_minions:minions/work/hunt/verify with entity @s data.leMinions.stats
