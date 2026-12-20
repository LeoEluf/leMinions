# Rolled loot waiting for room is never thrown away.
$execute if data entity @s data.leMinions.hunt.mobs[{n:$(n)}].loot run return 0
$scoreboard players set #hunt_x leMinions.temp $(x)
$scoreboard players set #hunt_z leMinions.temp $(z)
$execute unless score #hunt_x leMinions.temp >= #area_min leMinions.temp run return run function le_minions:minions/work/hunt/drop {n:$(n)}
$execute unless score #hunt_x leMinions.temp <= #area_r leMinions.temp run return run function le_minions:minions/work/hunt/drop {n:$(n)}
$execute unless score #hunt_z leMinions.temp >= #area_min leMinions.temp run return run function le_minions:minions/work/hunt/drop {n:$(n)}
$execute unless score #hunt_z leMinions.temp <= #area_r leMinions.temp run return run function le_minions:minions/work/hunt/drop {n:$(n)}
scoreboard players set #hunt_fits leMinions.temp 0
$execute positioned ~$(x) ~$(y) ~$(z) if function le_minions:minions/work/hunt/fit run scoreboard players set #hunt_fits leMinions.temp 1
$execute positioned ~$(x) ~$(y) ~$(z) if entity @e[type=minecraft:marker,tag=leMinions.minion,distance=..0.6] run scoreboard players set #hunt_fits leMinions.temp 0
$execute if score #hunt_fits leMinions.temp matches 0 run function le_minions:minions/work/hunt/drop {n:$(n)}
