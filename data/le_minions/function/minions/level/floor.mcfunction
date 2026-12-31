# Executor: minion marker. XP never sits below the threshold of the level already reached: thresholds can rise in an
# update, levels never go down. Negative XP (a level held by hand) is left alone.
scoreboard players set #xp_floor leMinions.temp 0
execute if data entity @s data.leMinions{level:2} run scoreboard players operation #xp_floor leMinions.temp = #xp_2 leMinions.temp
execute if data entity @s data.leMinions{level:3} run scoreboard players operation #xp_floor leMinions.temp = #xp_3 leMinions.temp
execute if data entity @s data.leMinions{level:4} run scoreboard players operation #xp_floor leMinions.temp = #xp_4 leMinions.temp
execute if data entity @s data.leMinions{level:5} run scoreboard players operation #xp_floor leMinions.temp = #xp_5 leMinions.temp
execute store result score #xp leMinions.temp run data get entity @s data.leMinions.xp
execute if score #xp leMinions.temp matches 0.. if score #xp leMinions.temp < #xp_floor leMinions.temp store result entity @s data.leMinions.xp int 1 run scoreboard players get #xp_floor leMinions.temp
