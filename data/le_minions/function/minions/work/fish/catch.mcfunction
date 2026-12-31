# Executor: fishing minion marker at its position. One roll of le_minions:fish/catch, credited once.
# The table is one stack of a plain item (the stock keeps only id and count). Like the grid minions, the amount never
# goes above the free space (only ink sacs come in more than one).
execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute unless score @s leMinions.capacity matches 1 run return fail
function le_minions:minions/work/hunt/loot/cleanup
summon minecraft:chest_minecart ~ ~ ~ {Silent:1b,Invulnerable:1b,NoGravity:1b,Tags:["leMinions.loot_holder"]}
loot replace entity @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder,distance=..1,limit=1] container.0 27 loot le_minions:fish/catch
data modify storage le_minions:stats loot_all set value []
data modify storage le_minions:stats loot_all append from entity @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder,distance=..1,limit=1] Items[0]
function le_minions:minions/work/hunt/loot/cleanup
execute unless data storage le_minions:stats loot_all[0].id run return fail

execute store result score #loot_free leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #made_from leMinions.temp = #stock_used leMinions.temp
scoreboard players operation #loot_free leMinions.temp -= #stock_used leMinions.temp
execute store result score #loot_one leMinions.temp run data get storage le_minions:stats loot_all[0].count 1
scoreboard players operation #loot_one leMinions.temp < #loot_free leMinions.temp
execute unless score #loot_one leMinions.temp matches 1.. run return fail
execute store result storage le_minions:stats loot_all[0].count int 1 run scoreboard players get #loot_one leMinions.temp

# Upgrade: Kitchen.
data modify storage le_minions:stats loot_event set from entity @s data.leMinions.stats
execute if function le_minions:minions/upgrades/effects/cooking/active run function le_minions:minions/upgrades/effects/cooking/apply
data modify storage le_minions:stats loot_queue set from storage le_minions:stats loot_all
function le_minions:minions/work/hunt/loot/deposit
function le_minions:minions/level/xp
function le_minions:minions/work/hunt/loot/event with storage le_minions:stats loot_event
# Bonus: chance of one more of the same catch.
execute if data entity @s data.leMinions.bonus.yield run data modify storage le_minions:stats perk_in set value {}
execute if data entity @s data.leMinions.bonus.yield run data modify storage le_minions:stats perk_in.id set string storage le_minions:stats loot_all[0].id 10
execute if data entity @s data.leMinions.bonus.yield run function le_minions:minions/perks/yield
execute store result score #made leMinions.temp run data get entity @s data.leMinions.item_count
scoreboard players operation #made leMinions.temp -= #made_from leMinions.temp
function le_minions:minions/stats/made
return 1
