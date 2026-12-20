# Executor: minion marker, at it. Adds one mob on a random valid cell of the area, at most #hunt_max.
function le_minions:minions/work/hunt/count
execute if score #hunt_count leMinions.temp >= #hunt_max leMinions.temp run return 0
# Cells already taken by this or a close mob minion, with or without entities.
execute as @e[type=minecraft:marker,tag=leMinions.hunter,distance=..12] at @s run function le_minions:minions/work/hunt/claim_own
data modify storage le_minions:stats hunt_cells set value []
data modify storage le_minions:stats get_grid set value {y:0,check:"hunt",cell:"work/hunt/cell"}
function le_minions:minions/work/area/scan
kill @e[type=minecraft:marker,tag=leMinions.hunt_claim,distance=..24]
scoreboard players set #hunt_cells leMinions.temp 0
execute store result score #hunt_cells leMinions.temp if data storage le_minions:stats hunt_cells[]
execute if score #hunt_cells leMinions.temp matches 0 run return run data modify entity @s data.leMinions.hunt.stuck set value 1b
data remove entity @s data.leMinions.hunt.stuck
data modify storage le_minions:stats hunt_p set value {i:0,last:0}
scoreboard players remove #hunt_cells leMinions.temp 1
execute store result storage le_minions:stats hunt_p.last int 1 run scoreboard players get #hunt_cells leMinions.temp
execute if score #hunt_cells leMinions.temp matches 1.. run function le_minions:minions/work/hunt/random with storage le_minions:stats hunt_p
function le_minions:minions/work/hunt/pick with storage le_minions:stats hunt_p

execute store result score #hunt_n leMinions.temp run data get entity @s data.leMinions.hunt.next
execute store result entity @s data.leMinions.hunt.next int 1 run scoreboard players add #hunt_n leMinions.temp 1
execute store result storage le_minions:stats hunt_e.n int 1 run scoreboard players get #hunt_n leMinions.temp
execute store result score #hunt_yaw leMinions.temp run random value 0..3
execute store result storage le_minions:stats hunt_e.yaw int 90 run scoreboard players get #hunt_yaw leMinions.temp
data modify storage le_minions:stats hunt_e.hp set from entity @s data.leMinions.stats.health
data modify entity @s data.leMinions.hunt.mobs append from storage le_minions:stats hunt_e
execute if entity @s[tag=leMinions.hunt_body] run function le_minions:minions/work/hunt/show
