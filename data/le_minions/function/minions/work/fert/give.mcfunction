# Executor: accepting minion marker, at it, after the bone meal was taken from the giver.
scoreboard players add @s leMinions.fert 1
tag @s add leMinions.ui_dirty
particle minecraft:happy_villager ~ ~.6 ~ 0.4 0.3 0.4 0 8 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
particle minecraft:happy_villager ~ ~.6 ~ 0.4 0.3 0.4 0 2 normal @a[tag=leMinions.part_reduced]
