# Replaces storage/roll_reward: the usual roll, times 1, 1, 2 or 3 (vanilla Fortune II ore_drops), never above the free space.
# Argument: max (from storage reward).
scoreboard players set #fortune_delta leMinions.temp 1
$execute if score #roll_max leMinions.temp matches 2.. store result score #fortune_delta leMinions.temp run random value 1..$(max)
execute store result score #fortune_mult leMinions.temp run random value 1..4
execute if score #fortune_mult leMinions.temp matches 1..2 run scoreboard players set #fortune_mult leMinions.temp 1
execute if score #fortune_mult leMinions.temp matches 3 run scoreboard players set #fortune_mult leMinions.temp 2
execute if score #fortune_mult leMinions.temp matches 4 run scoreboard players set #fortune_mult leMinions.temp 3
scoreboard players operation #fortune_delta leMinions.temp *= #fortune_mult leMinions.temp
execute store result score #fortune_free leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #fortune_free leMinions.temp -= #stock_used leMinions.temp
scoreboard players operation #fortune_delta leMinions.temp < #fortune_free leMinions.temp
execute store result storage le_minions:stats reward.delta int 1 run scoreboard players get #fortune_delta leMinions.temp
return run function le_minions:minions/storage/change with storage le_minions:stats reward
