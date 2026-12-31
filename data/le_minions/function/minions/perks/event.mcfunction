# Executor: minion marker with bonus.event, from event/roll. Turns "1 in #event_max" into a shorter one, rounded, never below 1.
execute store result score #pk_v leMinions.temp run data get entity @s data.leMinions.bonus.event
scoreboard players add #pk_v leMinions.temp 100
scoreboard players operation #event_max leMinions.temp *= #100 leMinions.temp
scoreboard players operation #pk_half leMinions.temp = #pk_v leMinions.temp
scoreboard players operation #pk_half leMinions.temp /= #2 leMinions.temp
scoreboard players operation #event_max leMinions.temp += #pk_half leMinions.temp
scoreboard players operation #event_max leMinions.temp /= #pk_v leMinions.temp
execute if score #event_max leMinions.temp matches ..0 run scoreboard players set #event_max leMinions.temp 1
execute store result storage le_minions:stats event.chance int 1 run scoreboard players get #event_max leMinions.temp
