# Executor: minion marker. Argument by score: #made = units just added to the stock by its own work.
# data.leMinions.made is the lifetime total: collecting, exporting and the Compactor never change it. It goes in the egg.
execute unless score #made leMinions.temp matches 1.. run return 0
execute store result score #made_total leMinions.temp run data get entity @s data.leMinions.made
execute store result entity @s data.leMinions.made int 1 run scoreboard players operation #made_total leMinions.temp += #made leMinions.temp
# Milestones: one comparison per credit. No goal score = nothing left to reach.
execute if score #made_total leMinions.temp >= @s leMinions.goal run function le_minions:minions/milestones/reached
# data.leMinions.rate = {from, b:[{m,n}]}: units per game minute (m), last 10 minutes only. It stays with the placed minion.
execute store result score #rate_min leMinions.temp run time query gametime
scoreboard players operation #rate_min leMinions.temp /= #1200 leMinions.temp
execute if data entity @s data.leMinions.rate.b[-1] store result score #rate_last leMinions.temp run data get entity @s data.leMinions.rate.b[-1].m
execute if data entity @s data.leMinions.rate.b[-1] if score #rate_last leMinions.temp = #rate_min leMinions.temp run return run function le_minions:minions/stats/rate_sum
data modify storage le_minions:stats rate_new set value {m:0,n:0}
execute store result storage le_minions:stats rate_new.m int 1 run scoreboard players get #rate_min leMinions.temp
execute store result storage le_minions:stats rate_new.n int 1 run scoreboard players get #made leMinions.temp
data modify entity @s data.leMinions.rate.b append from storage le_minions:stats rate_new
scoreboard players operation #rate_old leMinions.temp = #rate_min leMinions.temp
scoreboard players remove #rate_old leMinions.temp 10
function le_minions:minions/stats/rate_prune
