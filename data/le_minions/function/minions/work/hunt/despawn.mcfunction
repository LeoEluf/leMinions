# Executor: minion marker. Removes its mobs and hit boxes; mobs[] is kept.
function le_minions:minions/work/hunt/mark
execute as @e[tag=leMinions.hunt_mine,distance=..7] run function le_minions:minions/work/hunt/discard
tag @s remove leMinions.hunt_body
