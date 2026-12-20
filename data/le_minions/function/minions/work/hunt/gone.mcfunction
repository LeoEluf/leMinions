# Removes the entities of mob n. effect 1: death poof and sound where the mob stands.
$function le_minions:minions/work/hunt/select {n:$(n)}
$scoreboard players set #hunt_effect leMinions.temp $(effect)
execute if score #hunt_effect leMinions.temp matches 1 at @e[type=minecraft:interaction,tag=leMinions.hunt_target,distance=..7,limit=1] run particle minecraft:poof ~ ~0.5 ~ 0.3 0.3 0.3 0.02 15 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
execute if score #hunt_effect leMinions.temp matches 1 at @e[type=minecraft:interaction,tag=leMinions.hunt_target,distance=..7,limit=1] run particle minecraft:poof ~ ~0.5 ~ 0.3 0.3 0.3 0.02 4 normal @a[tag=leMinions.part_reduced]
execute if score #hunt_effect leMinions.temp matches 1 at @e[type=minecraft:interaction,tag=leMinions.hunt_target,distance=..7,limit=1] run function le_minions:minions/work/hunt/sound_death with entity @s data.leMinions.stats.sounds
execute as @e[tag=leMinions.hunt_target,distance=..7] run function le_minions:minions/work/hunt/discard
