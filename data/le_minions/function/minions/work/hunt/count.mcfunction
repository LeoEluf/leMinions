scoreboard players set #hunt_count leMinions.temp 0
execute store result score #hunt_count leMinions.temp if data entity @s data.leMinions.hunt.mobs[]
