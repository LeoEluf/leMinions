scoreboard players set #prep leMinions.temp 0
$execute positioned ~$(x) ~$(y) ~$(z) if block ~ ~ ~ minecraft:air if block ~ ~-1 ~ #le_minions:type_3/soil store success score #prep leMinions.temp run setblock ~ ~-1 ~ $(soil)
execute if score #prep leMinions.temp matches 1 run function le_minions:minions/level/effort
