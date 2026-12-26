scoreboard players set #prob leMinions.temp 0
execute if score #st leMinions.temp matches 3..4 run scoreboard players set #prob leMinions.temp 1
execute if score #xp leMinions.temp matches 1 run scoreboard players set #prob leMinions.temp 1
scoreboard players set #m leMinions.temp 1
execute if score @s leMinions.f_state matches 1 unless score #st leMinions.temp matches 1 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_state matches 2 unless score #st leMinions.temp matches 2 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_state matches 3 unless score #st leMinions.temp matches 3 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_state matches 4 unless score #st leMinions.temp matches 4 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_state matches 5 unless score #xp leMinions.temp matches 1 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_state matches 6 unless score #prob leMinions.temp matches 1 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_fam matches 1 unless score #fam leMinions.temp matches 1 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_fam matches 2 unless score #fam leMinions.temp matches 2 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_fam matches 3 unless score #fam leMinions.temp matches 3 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_fam matches 4 unless score #fam leMinions.temp matches 4 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_fam matches 5 unless score #fam leMinions.temp matches 5 run scoreboard players set #m leMinions.temp 0
execute if score @s leMinions.f_fam matches 6 unless score #fam leMinions.temp matches 6 run scoreboard players set #m leMinions.temp 0
