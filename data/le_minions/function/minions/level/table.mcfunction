# Executor: minion marker. The only place with the level numbers. Output scores (leMinions.temp):
# #lv (0 = not migrated yet), #lv_mult (% of the base action time), #lv_cap (capacity without storage upgrades).
scoreboard players set #lv leMinions.temp 0
execute store result score #lv leMinions.temp run data get entity @s data.leMinions.level
scoreboard players set #lv_mult leMinions.temp 100
scoreboard players set #lv_cap leMinions.temp 64
execute if score #lv leMinions.temp matches 1 run scoreboard players set #lv_mult leMinions.temp 160
execute if score #lv leMinions.temp matches 1 run scoreboard players set #lv_cap leMinions.temp 32
execute if score #lv leMinions.temp matches 2 run scoreboard players set #lv_mult leMinions.temp 135
execute if score #lv leMinions.temp matches 2 run scoreboard players set #lv_cap leMinions.temp 48
execute if score #lv leMinions.temp matches 3 run scoreboard players set #lv_mult leMinions.temp 115
execute if score #lv leMinions.temp matches 3 run scoreboard players set #lv_cap leMinions.temp 64
execute if score #lv leMinions.temp matches 4 run scoreboard players set #lv_cap leMinions.temp 96
execute if score #lv leMinions.temp matches 5.. run scoreboard players set #lv_mult leMinions.temp 85
execute if score #lv leMinions.temp matches 5.. run scoreboard players set #lv_cap leMinions.temp 128
