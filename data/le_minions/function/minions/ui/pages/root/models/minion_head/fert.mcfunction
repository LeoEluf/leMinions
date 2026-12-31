# Executor: farming minion marker. Bone meal kept by the Fertilizer upgrade, and charges waiting to be used.
data modify storage le_minions:ui fert set value {meal:0,n:0}
execute if data entity @s data.leMinions.stock[{id:"bone_meal"}] store result storage le_minions:ui fert.meal int 1 run data get entity @s data.leMinions.stock[{id:"bone_meal"}].count
execute if score @s leMinions.fert matches 1.. store result storage le_minions:ui fert.n int 1 run scoreboard players get @s leMinions.fert
execute if entity @s[tag=leMinions.fertilizer] run function le_minions:minions/ui/pages/root/models/minion_head/fert_meal with storage le_minions:ui fert
execute if score @s leMinions.fert matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/fert_line with storage le_minions:ui fert
data remove storage le_minions:ui fert
