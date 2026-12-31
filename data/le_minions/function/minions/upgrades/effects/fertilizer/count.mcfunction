# Argument: seed. #fz_seeds and #fz_meal = stored seeds and bone meal.
scoreboard players set #fz_seeds leMinions.temp 0
scoreboard players set #fz_meal leMinions.temp 0
$execute if data entity @s data.leMinions.stock[{id:"$(seed)"}] store result score #fz_seeds leMinions.temp run data get entity @s data.leMinions.stock[{id:"$(seed)"}].count
execute if data entity @s data.leMinions.stock[{id:"bone_meal"}] store result score #fz_meal leMinions.temp run data get entity @s data.leMinions.stock[{id:"bone_meal"}].count
