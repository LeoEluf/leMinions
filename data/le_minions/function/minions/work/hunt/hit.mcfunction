# Reward of technical/hunt_hit: run by a player who just attacked an interaction entity (ours or not).
advancement revoke @s only le_minions:technical/hunt_hit
# Damage by the held weapon; bare hand and other items deal 2.
scoreboard players set #hunt_dmg leMinions.temp 2
execute if items entity @s weapon.mainhand #le_minions:hunt/damage_4 run scoreboard players set #hunt_dmg leMinions.temp 4
execute if items entity @s weapon.mainhand #le_minions:hunt/damage_5 run scoreboard players set #hunt_dmg leMinions.temp 5
execute if items entity @s weapon.mainhand #le_minions:hunt/damage_6 run scoreboard players set #hunt_dmg leMinions.temp 6
execute if items entity @s weapon.mainhand #le_minions:hunt/damage_7 run scoreboard players set #hunt_dmg leMinions.temp 7
execute if items entity @s weapon.mainhand #le_minions:hunt/damage_8 run scoreboard players set #hunt_dmg leMinions.temp 8
tag @s add leMinions.striker
execute as @e[type=minecraft:interaction,tag=leMinions.hunt_box,distance=..8] at @s run function le_minions:minions/work/hunt/hit_box
tag @s remove leMinions.striker
