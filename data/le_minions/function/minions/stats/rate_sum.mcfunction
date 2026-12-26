execute store result score #rate_last leMinions.temp run data get entity @s data.leMinions.rate.b[-1].n
execute store result entity @s data.leMinions.rate.b[-1].n int 1 run scoreboard players operation #rate_last leMinions.temp += #made leMinions.temp
