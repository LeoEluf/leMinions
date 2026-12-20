execute as @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder,distance=..1] run function le_minions:minions/work/hunt/loot/discard_holder
execute as @e[tag=leMinions.loot_dummy,distance=..1] run function le_minions:minions/work/hunt/loot/discard_dummy
kill @e[type=minecraft:armor_stand,tag=leMinions.loot_looter,distance=..1]
