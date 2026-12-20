# Reward of technical/hunt_hit: run by a player who just attacked an interaction entity (ours or not).
advancement revoke @s only le_minions:technical/hunt_hit
# Cooldown: one per player, shared by every minion mob. leMinions.hit_last is the game time of the last accepted
# hit; nothing counts down. A negative difference (clock went back) releases the hit.
scoreboard players set #hit_blocked leMinions.temp 0
scoreboard players set #hit_accepted leMinions.temp 0
execute store result score #hit_now leMinions.temp run time query gametime
scoreboard players operation #hit_since leMinions.temp = #hit_now leMinions.temp
execute if score @s leMinions.hit_last matches -2147483648.. run scoreboard players operation #hit_since leMinions.temp -= @s leMinions.hit_last
execute if score @s leMinions.hit_last matches -2147483648.. if score #hit_since leMinions.temp matches 0.. if score #hit_since leMinions.temp < #hit_cooldown leMinions.temp run scoreboard players set #hit_blocked leMinions.temp 1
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
execute if score #hit_accepted leMinions.temp matches 1 run scoreboard players operation @s leMinions.hit_last = #hit_now leMinions.temp
