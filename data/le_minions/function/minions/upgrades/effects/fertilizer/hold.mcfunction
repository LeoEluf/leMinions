# Executor: minion marker. storage le_minions:stats export_queue without what the upgrade needs: the bone meal, and the seeds
# until the 16 bone meal are stored. Collecting by hand still gives everything.
data remove storage le_minions:stats export_queue[{id:"bone_meal"}]
scoreboard players set #fz_meal leMinions.temp 0
execute if data entity @s data.leMinions.stock[{id:"bone_meal"}] store result score #fz_meal leMinions.temp run data get entity @s data.leMinions.stock[{id:"bone_meal"}].count
execute if score #fz_meal leMinions.temp matches 16.. run return 1
data remove storage le_minions:stats export_queue[{id:"wheat_seeds"}]
data remove storage le_minions:stats export_queue[{id:"beetroot_seeds"}]
return 1
