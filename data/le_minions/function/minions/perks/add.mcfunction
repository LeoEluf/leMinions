scoreboard players set #pk_v leMinions.temp 0
$execute store result score #pk_v leMinions.temp run data get storage le_minions:stats perk_v.$(k)
$scoreboard players operation #pk_$(k) leMinions.temp += #pk_v leMinions.temp
