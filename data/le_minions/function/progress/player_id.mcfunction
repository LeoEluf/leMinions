# Executor: a player. Stable number used to find the same player again on a later tick.
execute if score @s leMinions.player_id matches 1.. run return 0
scoreboard players add #next_player leMinions.player_id 1
scoreboard players operation @s leMinions.player_id = #next_player leMinions.player_id
