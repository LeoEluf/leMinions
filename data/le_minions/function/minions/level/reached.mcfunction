# Executor: minion marker. #lv_new = level earned by the stored XP; #lv = current level.
execute store result score #lv leMinions.temp run data get entity @s data.leMinions.level
execute store result score #xp leMinions.temp run data get entity @s data.leMinions.xp
scoreboard players set #lv_new leMinions.temp 1
execute if score #xp leMinions.temp >= #xp_2 leMinions.temp run scoreboard players set #lv_new leMinions.temp 2
execute if score #xp leMinions.temp >= #xp_3 leMinions.temp run scoreboard players set #lv_new leMinions.temp 3
execute if score #xp leMinions.temp >= #xp_4 leMinions.temp run scoreboard players set #lv_new leMinions.temp 4
execute if score #xp leMinions.temp >= #xp_5 leMinions.temp run scoreboard players set #lv_new leMinions.temp 5
