# Executor: mob minion marker, when the cycle timer ends (capacity was checked by can_work).
# Steps alternate: spawn, hunt. Each takes half the action time, so there is at most one reward per action time.
execute unless data entity @s data.leMinions.hunt{v:2} run function le_minions:minions/work/hunt/init
execute unless function le_minions:minions/work/hunt/loaded run return run function le_minions:minions/work/finish
function le_minions:minions/work/hunt/limit
function le_minions:minions/work/hunt/shape
function le_minions:minions/work/hunt/prune
scoreboard players set #hunt_harvest leMinions.temp 0
execute if data entity @s data.leMinions.hunt{phase:"harvest"} run scoreboard players set #hunt_harvest leMinions.temp 1
execute if score #hunt_harvest leMinions.temp matches 0 run function le_minions:minions/work/hunt/spawn_phase
execute if score #hunt_harvest leMinions.temp matches 1 run function le_minions:minions/work/hunt/harvest
data modify entity @s data.leMinions.hunt.phase set value "harvest"
execute if score #hunt_harvest leMinions.temp matches 1 run data modify entity @s data.leMinions.hunt.phase set value "spawn"
function le_minions:minions/work/finish
scoreboard players operation @s leMinions.timer /= #2 leMinions.temp
tag @s add leMinions.ui_dirty
