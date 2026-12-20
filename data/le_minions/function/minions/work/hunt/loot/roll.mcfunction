# Executor: owner marker at its position. Argument: n. Asks the vanilla loot table of this game version.
# A temporary default mob is the victim (same variant as the visual one, which keeps an empty loot table) and a
# temporary container receives the items: no item entity is created. Both live only inside this function.
data modify storage le_minions:stats loot_mob set from entity @s data.leMinions.stats
# A roll cut off by the command limit may have left a holder or a dummy here: never reuse them.
function le_minions:minions/work/hunt/loot/cleanup
summon minecraft:chest_minecart ~ ~ ~ {Silent:1b,Invulnerable:1b,NoGravity:1b,Tags:["leMinions.loot_holder"]}
function le_minions:minions/work/hunt/loot/dummy with storage le_minions:stats loot_mob
execute unless entity @e[tag=leMinions.loot_dummy,distance=..1] run return run function le_minions:minions/work/hunt/loot/cleanup
# Lethal hit of a player: player context. Otherwise the minion: no player in the context.
scoreboard players set #loot_player leMinions.temp 0
execute if entity @a[tag=leMinions.striker] run scoreboard players set #loot_player leMinions.temp 1
execute if score #loot_player leMinions.temp matches 0 if function le_minions:minions/upgrades/effects/looting/active run scoreboard players set #loot_player leMinions.temp 2
execute if score #loot_player leMinions.temp matches 2 run function le_minions:minions/upgrades/effects/looting/roll
execute if score #loot_player leMinions.temp matches 1 as @a[tag=leMinions.striker,limit=1] run function le_minions:minions/work/hunt/loot/kill_table
execute if score #loot_player leMinions.temp matches 0 if data storage le_minions:stats loot_mob.auto_table run function le_minions:minions/work/hunt/loot/auto_table with storage le_minions:stats loot_mob
execute if score #loot_player leMinions.temp matches 0 unless data storage le_minions:stats loot_mob.auto_table run function le_minions:minions/work/hunt/loot/kill_table
$data modify entity @s data.leMinions.hunt.mobs[{n:$(n)}].loot set value []
$data modify entity @s data.leMinions.hunt.mobs[{n:$(n)}].loot append from entity @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder,distance=..1,limit=1] Items[]
function le_minions:minions/work/hunt/loot/cleanup
