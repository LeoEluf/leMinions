# Executor: minion marker. Reads the milestones of this minion; nothing is stored, so old minions, big credits and eggs need no migration.
# #ms_top = highest one reached; #ms_pend = reached and not received (its src is not in perks[]); #ms_n = lowest of those;
# #ms_goal and #ms_k = next goal and its number (0 = none left).
scoreboard players set #ms_top leMinions.temp 0
scoreboard players set #ms_pend leMinions.temp 0
scoreboard players set #ms_n leMinions.temp 0
scoreboard players set #ms_goal leMinions.temp 0
scoreboard players set #ms_k leMinions.temp 0
data remove storage le_minions:stats ms
function le_minions:minions/milestones/load with entity @s data.leMinions
execute unless data storage le_minions:stats ms.m4 run return 0
scoreboard players set #ms_made leMinions.temp 0
execute store result score #ms_made leMinions.temp run data get entity @s data.leMinions.made
execute store result score #ms_g leMinions.temp run data get storage le_minions:stats ms.m4
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless score #ms_top leMinions.temp matches 1.. run scoreboard players set #ms_top leMinions.temp 4
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m4"}] run scoreboard players set #ms_n leMinions.temp 4
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m4"}] run scoreboard players add #ms_pend leMinions.temp 1
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players set #ms_k leMinions.temp 4
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players operation #ms_goal leMinions.temp = #ms_g leMinions.temp
execute store result score #ms_g leMinions.temp run data get storage le_minions:stats ms.m3
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless score #ms_top leMinions.temp matches 1.. run scoreboard players set #ms_top leMinions.temp 3
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m3"}] run scoreboard players set #ms_n leMinions.temp 3
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m3"}] run scoreboard players add #ms_pend leMinions.temp 1
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players set #ms_k leMinions.temp 3
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players operation #ms_goal leMinions.temp = #ms_g leMinions.temp
execute store result score #ms_g leMinions.temp run data get storage le_minions:stats ms.m2
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless score #ms_top leMinions.temp matches 1.. run scoreboard players set #ms_top leMinions.temp 2
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m2"}] run scoreboard players set #ms_n leMinions.temp 2
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m2"}] run scoreboard players add #ms_pend leMinions.temp 1
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players set #ms_k leMinions.temp 2
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players operation #ms_goal leMinions.temp = #ms_g leMinions.temp
execute store result score #ms_g leMinions.temp run data get storage le_minions:stats ms.m1
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless score #ms_top leMinions.temp matches 1.. run scoreboard players set #ms_top leMinions.temp 1
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m1"}] run scoreboard players set #ms_n leMinions.temp 1
execute if score #ms_made leMinions.temp >= #ms_g leMinions.temp unless data entity @s data.leMinions.perks[{src:"m1"}] run scoreboard players add #ms_pend leMinions.temp 1
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players set #ms_k leMinions.temp 1
execute unless score #ms_made leMinions.temp >= #ms_g leMinions.temp run scoreboard players operation #ms_goal leMinions.temp = #ms_g leMinions.temp
return 1
