# Executor: the player. Steps of a quarter block, up to 10 blocks. The barrel goes in the last free cell before a solid block,
# or in the water itself, for the Fisher.
scoreboard players remove #mv_ray leMinions.temp 1
execute if score #mv_ray leMinions.temp matches ..-1 run return fail
execute if block ^ ^ ^0.25 minecraft:water positioned ^ ^ ^0.25 align xyz positioned ~.5 ~ ~.5 run return run function le_minions:minions/move/target
execute unless block ^ ^ ^0.25 #le_minions:mob_space align xyz positioned ~.5 ~ ~.5 run return run function le_minions:minions/move/target
execute positioned ^ ^ ^0.25 run return run function le_minions:minions/move/ray
