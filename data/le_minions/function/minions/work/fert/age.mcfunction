# Positioned at the plant. Argument: block. Stages as in the game: 2 to 5 for wheat, carrots and potatoes; 1, with 75% chance, for beetroots;
# 1 for sweet berries.
scoreboard players set #fz_age leMinions.temp -1
scoreboard players set #fz_max leMinions.temp 7
execute if data storage le_minions:stats fert{block:"beetroots"} run scoreboard players set #fz_max leMinions.temp 3
execute if data storage le_minions:stats fert{block:"sweet_berry_bush"} run scoreboard players set #fz_max leMinions.temp 3
$function le_minions:minions/work/fert/age_low {block:"$(block)"}
$execute if score #fz_max leMinions.temp matches 7 run function le_minions:minions/work/fert/age_high {block:"$(block)"}
execute if score #fz_age leMinions.temp matches -1 run return 0
execute store result score #fz_step leMinions.temp run random value 2..5
execute if data storage le_minions:stats fert{block:"beetroots"} store result score #fz_step leMinions.temp run random value 0..3
execute if score #fz_max leMinions.temp matches 3 if score #fz_step leMinions.temp matches 1.. run scoreboard players set #fz_step leMinions.temp 1
scoreboard players operation #fz_age leMinions.temp += #fz_step leMinions.temp
scoreboard players operation #fz_age leMinions.temp < #fz_max leMinions.temp
execute store result storage le_minions:stats fert.age int 1 run scoreboard players get #fz_age leMinions.temp
execute if score #fz_step leMinions.temp matches 1.. run function le_minions:minions/work/fert/set with storage le_minions:stats fert
particle minecraft:happy_villager ~ ~.4 ~ 0.3 0.2 0.3 0 8 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
particle minecraft:happy_villager ~ ~.4 ~ 0.3 0.2 0.3 0 2 normal @a[tag=leMinions.part_reduced]
return 1
