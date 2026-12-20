# Short visual distance: appear within 12 blocks, vanish past 16. Only the picture; the cycle is the same.
execute if entity @a[distance=..12,gamemode=!spectator] run return run scoreboard players set #hunt_want leMinions.temp 1
execute if entity @s[tag=leMinions.hunt_body] if entity @a[distance=..16,gamemode=!spectator] run scoreboard players set #hunt_want leMinions.temp 1
