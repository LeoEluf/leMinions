# Executor: minion marker, automatic kill (minions/work/hunt/loot/roll). The vanilla table is asked again with a
# temporary non-player attacker holding Looting II: enchanted counts apply, killed_by_player drops do not.
summon minecraft:armor_stand ~ ~ ~ {Marker:1b,Invisible:1b,NoGravity:1b,Tags:["leMinions.loot_looter"],equipment:{mainhand:{id:"minecraft:iron_sword",count:1,components:{"minecraft:enchantments":{"minecraft:looting":2}}}}}
execute unless data storage le_minions:stats loot_mob.auto_table as @e[type=minecraft:armor_stand,tag=leMinions.loot_looter,distance=..1,limit=1] run function le_minions:minions/work/hunt/loot/kill_table
execute if data storage le_minions:stats loot_mob.auto_table_looting run function le_minions:minions/upgrades/effects/looting/table with storage le_minions:stats loot_mob
kill @e[type=minecraft:armor_stand,tag=leMinions.loot_looter,distance=..1]
