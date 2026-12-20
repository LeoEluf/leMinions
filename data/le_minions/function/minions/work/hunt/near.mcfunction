# Appears within 24 blocks, disappears beyond 32, so walking on the edge does not make the mobs flicker.
execute if score .mob_dist leMinions.config matches -1 run return run function le_minions:panel/near_short
execute if entity @a[distance=..24,gamemode=!spectator] run return run scoreboard players set #hunt_want leMinions.temp 1
execute if entity @s[tag=leMinions.hunt_body] if entity @a[distance=..32,gamemode=!spectator] run scoreboard players set #hunt_want leMinions.temp 1
