execute unless data storage le_minions:stats rate_queue[0] run return 0
execute store result score #rate_last leMinions.temp run data get storage le_minions:stats rate_queue[0].m
execute store result score #rate_n leMinions.temp run data get storage le_minions:stats rate_queue[0].n
execute if score #rate_last leMinions.temp > #rate_old leMinions.temp run scoreboard players operation #rate_hour leMinions.temp += #rate_n leMinions.temp
data remove storage le_minions:stats rate_queue[0]
function le_minions:minions/stats/rate_total
