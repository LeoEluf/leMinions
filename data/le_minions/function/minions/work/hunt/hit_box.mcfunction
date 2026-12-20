# Executor: a hit box at its position. Acts only if the striker is its last attacker, then forgets it.
scoreboard players set #struck leMinions.temp 0
execute on attacker if entity @s[tag=leMinions.striker] run scoreboard players set #struck leMinions.temp 1
execute if score #struck leMinions.temp matches 0 run return 0
data remove entity @s attack
# Cooldown, or this click already took a box: the attack is only forgotten, so it cannot count later.
execute if score #hit_blocked leMinions.temp matches 1 run return 0
scoreboard players set #hit_blocked leMinions.temp 1
data modify storage le_minions:stats hunt_h set value {n:0}
execute store result storage le_minions:stats hunt_h.n int 1 run scoreboard players get @s leMinions.hunt_n
scoreboard players set #hunt_owner leMinions.temp 0
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute as @e[type=minecraft:marker,tag=leMinions.minion,tag=leMinions.hunter,distance=..7] if score @s leMinions.id = #minion_id leMinions.temp at @s run function le_minions:minions/work/hunt/hurt with storage le_minions:stats hunt_h
# No owner left (marker deleted by command): remove the leftovers, nothing is paid.
execute if score #hunt_owner leMinions.temp matches 1 run return 0
execute as @e[tag=leMinions.hunt_mob,distance=..1] if score @s leMinions.id = #minion_id leMinions.temp run function le_minions:minions/work/hunt/discard
kill @s
