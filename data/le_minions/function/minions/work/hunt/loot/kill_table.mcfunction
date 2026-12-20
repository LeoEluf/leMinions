# The vanilla death of the dummy. The executor is the killer: a player gives killed_by_player, Looting and Fire
# Aspect of the held weapon; the marker gives none of them.
loot replace entity @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder,distance=..1,limit=1] container.0 27 kill @e[tag=leMinions.loot_dummy,distance=..1,limit=1]
