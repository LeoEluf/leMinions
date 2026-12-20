# Load: no roll is running, so any holder or dummy left was cut off by the command limit.
execute as @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder] run function le_minions:minions/work/hunt/loot/discard_holder
execute as @e[tag=leMinions.loot_dummy] at @s run function le_minions:minions/work/hunt/loot/discard_dummy
kill @e[type=minecraft:armor_stand,tag=leMinions.loot_looter]
