# Wood minions: the chosen side, or the four sides in all-positions mode. Offsets match work/tree/planting/plant.
scoreboard players operation #minion_id leMinions.temp = @s leMinions.id
execute store result score #holo_height leMinions.temp run data get entity @s data.leMinions.stats.height_max
execute if data entity @s data.leMinions.wood{dir:"north"} run function le_minions:minions/holo/tree/side {side:"north",x:0,z:-2}
execute if data entity @s data.leMinions.wood{dir:"all"} run function le_minions:minions/holo/tree/side {side:"north",x:0,z:-2}
execute if data entity @s data.leMinions.wood{dir:"east"} run function le_minions:minions/holo/tree/side {side:"east",x:2,z:0}
execute if data entity @s data.leMinions.wood{dir:"all"} run function le_minions:minions/holo/tree/side {side:"east",x:2,z:0}
execute if data entity @s data.leMinions.wood{dir:"south"} run function le_minions:minions/holo/tree/side {side:"south",x:0,z:2}
execute if data entity @s data.leMinions.wood{dir:"all"} run function le_minions:minions/holo/tree/side {side:"south",x:0,z:2}
execute if data entity @s data.leMinions.wood{dir:"west"} run function le_minions:minions/holo/tree/side {side:"west",x:-2,z:0}
execute if data entity @s data.leMinions.wood{dir:"all"} run function le_minions:minions/holo/tree/side {side:"west",x:-2,z:0}
execute unless data entity @s data.leMinions.wood.dir run function le_minions:minions/holo/tree/side {side:"north",x:0,z:-2}
