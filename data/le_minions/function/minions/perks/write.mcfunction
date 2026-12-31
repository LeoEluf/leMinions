scoreboard players set #pk_v leMinions.temp 0
$execute store result score #pk_v leMinions.temp run data get storage le_minions:stats perks.limits.$(k)
$scoreboard players operation #pk_$(k) leMinions.temp < #pk_v leMinions.temp
$execute if score #pk_$(k) leMinions.temp matches 1.. store result entity @s data.leMinions.bonus.$(k) int 1 run scoreboard players get #pk_$(k) leMinions.temp
