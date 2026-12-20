# Executor: minion marker. #lv_new is higher than the stored level, so each level is celebrated once.
# Capacity, time and slots change now; the running action timer is not restarted.
execute store result entity @s data.leMinions.level int 1 run scoreboard players get #lv_new leMinions.temp
function le_minions:minions/level/apply
tag @s add leMinions.ui_dirty
tag @s add leMinions.reg_dirty
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0.25 30 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.3 0.4 0.3 0.25 8 normal @a[tag=leMinions.part_reduced]
execute at @s run particle minecraft:happy_villager ~ ~1.2 ~ 0.4 0.4 0.4 0 12 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
execute at @s run particle minecraft:happy_villager ~ ~1.2 ~ 0.4 0.4 0.4 0 3 normal @a[tag=leMinions.part_reduced]
execute at @s run function le_minions:sound/level_up
data modify storage le_minions:stats level_up set value {}
execute store result storage le_minions:stats level_up.level int 1 run scoreboard players get #lv_new leMinions.temp
function le_minions:minions/level/announce with storage le_minions:stats level_up
