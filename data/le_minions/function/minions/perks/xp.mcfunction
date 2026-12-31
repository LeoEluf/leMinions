# Executor: minion marker with bonus.xp. Raises #xp_base, the ticks this action is worth (level/xp and level/effort).
execute store result score #pk_v leMinions.temp run data get entity @s data.leMinions.bonus.xp
scoreboard players add #pk_v leMinions.temp 100
scoreboard players operation #xp_base leMinions.temp *= #pk_v leMinions.temp
scoreboard players operation #xp_base leMinions.temp /= #100 leMinions.temp
