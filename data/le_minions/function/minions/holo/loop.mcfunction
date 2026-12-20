# Executor: minion marker with a running holographic plan, at its own position. One pulse every 20 ticks.
scoreboard players remove @s leMinions.holo 1
execute if entity @s[tag=leMinions.removing] run scoreboard players set @s leMinions.holo 0
execute if score @s leMinions.holo matches ..0 run return run function le_minions:minions/holo/end
scoreboard players operation #holo_phase leMinions.temp = @s leMinions.holo
scoreboard players operation #holo_phase leMinions.temp %= #20 leMinions.temp
execute if score #holo_phase leMinions.temp matches 0 run function le_minions:minions/holo/pulse
