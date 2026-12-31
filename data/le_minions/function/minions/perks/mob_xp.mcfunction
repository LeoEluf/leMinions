# Executor: mob minion marker with bonus.mob_xp, from work/hunt/exp/add. #exp_gain is in half points, often 1 to 3:
# the fraction is drawn, so the average is exact.
execute store result score #pk_v leMinions.temp run data get entity @s data.leMinions.bonus.mob_xp
scoreboard players add #pk_v leMinions.temp 100
scoreboard players operation #exp_gain leMinions.temp *= #pk_v leMinions.temp
execute store result score #pk_roll leMinions.temp run random value 0..99
scoreboard players operation #exp_gain leMinions.temp += #pk_roll leMinions.temp
scoreboard players operation #exp_gain leMinions.temp /= #100 leMinions.temp
