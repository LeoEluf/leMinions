# Drops the minutes up to #rate_old. The newest entry is always kept.
execute unless data entity @s data.leMinions.rate.b[1] run return 0
execute store result score #rate_last leMinions.temp run data get entity @s data.leMinions.rate.b[0].m
execute if score #rate_last leMinions.temp > #rate_old leMinions.temp run return 0
data remove entity @s data.leMinions.rate.b[0]
function le_minions:minions/stats/rate_prune
