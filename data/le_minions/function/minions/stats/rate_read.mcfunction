# Executor: minion marker. #rate_hour = units per hour over the last 10 minutes, or -1 while there are less than 2 minutes of data.
scoreboard players set #rate_hour leMinions.temp -1
execute unless data entity @s data.leMinions.rate.from run return 0
execute store result score #rate_from leMinions.temp run data get entity @s data.leMinions.rate.from
execute store result score #rate_now leMinions.temp run time query gametime
scoreboard players operation #rate_span leMinions.temp = #rate_now leMinions.temp
scoreboard players operation #rate_span leMinions.temp -= #rate_from leMinions.temp
execute unless score #rate_span leMinions.temp matches 2400.. run return 0
# The window starts with the oldest minute still counted, or when the measure started.
scoreboard players operation #rate_old leMinions.temp = #rate_now leMinions.temp
scoreboard players operation #rate_old leMinions.temp /= #1200 leMinions.temp
scoreboard players remove #rate_old leMinions.temp 10
scoreboard players operation #rate_first leMinions.temp = #rate_old leMinions.temp
scoreboard players add #rate_first leMinions.temp 1
scoreboard players operation #rate_first leMinions.temp *= #1200 leMinions.temp
scoreboard players operation #rate_first leMinions.temp > #rate_from leMinions.temp
scoreboard players operation #rate_span leMinions.temp = #rate_now leMinions.temp
scoreboard players operation #rate_span leMinions.temp -= #rate_first leMinions.temp
scoreboard players operation #rate_span leMinions.temp /= #10 leMinions.temp
scoreboard players set #rate_hour leMinions.temp 0
data modify storage le_minions:stats rate_queue set from entity @s data.leMinions.rate.b
function le_minions:minions/stats/rate_total
data remove storage le_minions:stats rate_queue
scoreboard players operation #rate_hour leMinions.temp *= #7200 leMinions.temp
scoreboard players operation #rate_hour leMinions.temp /= #rate_span leMinions.temp
