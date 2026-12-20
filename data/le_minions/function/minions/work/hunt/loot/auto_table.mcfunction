# Arguments: auto_table (from stats). Only for mobs whose vanilla drops all require a player.
$loot replace entity @e[type=minecraft:chest_minecart,tag=leMinions.loot_holder,distance=..1,limit=1] container.0 27 loot $(auto_table)
