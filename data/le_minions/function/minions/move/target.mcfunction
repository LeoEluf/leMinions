# Executor: the player, positioned at the bottom center of the cell for the barrel; the minion (leMinions.mv_now) goes one above.
# Same rules as minions/new/install. #mv_bad: 0 = fine, 1 far, 2 no room, 3 another minion, 4 someone inside, 10 its own place.
scoreboard players set #mv_hit leMinions.temp 1
scoreboard players set #mv_bad leMinions.temp 0
execute positioned ~ ~.5 ~ if entity @a[gamemode=!spectator,distance=..3] positioned ~-.5 ~-.5 ~-.5 if entity @a[gamemode=!spectator,dx=0,dy=1,dz=0] run scoreboard players set #mv_bad leMinions.temp 4
execute positioned ~ ~1 ~ if entity @e[type=marker,tag=leMinions.minion,tag=!leMinions.mv_now,distance=..3] run scoreboard players set #mv_bad leMinions.temp 3
execute unless block ~ ~ ~ #le_minions:mob_space unless block ~ ~ ~ minecraft:water run scoreboard players set #mv_bad leMinions.temp 2
execute unless block ~ ~1 ~ #le_minions:mob_space run scoreboard players set #mv_bad leMinions.temp 2
execute positioned ~ ~1 ~ unless entity @e[type=marker,tag=leMinions.mv_now,distance=..20] run scoreboard players set #mv_bad leMinions.temp 1
execute if entity @e[type=marker,tag=leMinions.mv_now,distance=..0.5] run scoreboard players set #mv_bad leMinions.temp 10
execute positioned ~ ~1 ~ if entity @e[type=marker,tag=leMinions.mv_now,distance=..0.5] run scoreboard players set #mv_bad leMinions.temp 10

execute if score #mv_go leMinions.temp matches 1 if score #mv_bad leMinions.temp matches 0 as @e[type=marker,tag=leMinions.mv_now,limit=1] run return run function le_minions:minions/move/go
execute if score #mv_go leMinions.temp matches 1 if score #mv_bad leMinions.temp matches 10 as @e[type=marker,tag=leMinions.mv_now,limit=1] run return run function le_minions:minions/move/cancel {text:"The minion stays here"}
execute if score #mv_go leMinions.temp matches 1 at @s run function le_minions:sound/deny
execute if score #mv_show leMinions.temp matches 0 run function le_minions:minions/move/preview
return 1
