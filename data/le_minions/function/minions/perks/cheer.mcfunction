# Arguments: name, text.
$title @a[tag=this_player] actionbar {text:"★ $(name): $(text)",color:"gold"}
execute at @s run particle minecraft:happy_villager ~ ~1.2 ~ 0.4 0.4 0.4 0 12 normal @a[tag=!leMinions.part_off]
execute at @s run function le_minions:sound/level_up
