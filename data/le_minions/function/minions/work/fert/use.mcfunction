# Executor: farming minion marker with a charge, from work/start, besides the normal action. get_grid.young = growing plants of this scan.
# One plant, drawn, grows like with bone meal in the game. Gives no XP.
execute store result score #fz leMinions.temp if data storage le_minions:stats get_grid.young[]
execute unless score #fz leMinions.temp matches 1.. run return 0
scoreboard players remove #fz leMinions.temp 1
data modify storage le_minions:stats fert set value {i:0,max:0}
execute store result storage le_minions:stats fert.max int 1 run scoreboard players get #fz leMinions.temp
# /random needs at least two values.
execute if score #fz leMinions.temp matches 1.. run function le_minions:minions/work/fert/roll with storage le_minions:stats fert
function le_minions:minions/work/fert/pick with storage le_minions:stats fert
data modify storage le_minions:stats fert.block set from storage le_minions:stats get_grid.criteria.block
data modify storage le_minions:stats fert.soil set from storage le_minions:stats get_grid.criteria.soil
scoreboard players set #fz_ok leMinions.temp 0
execute store result score #fz_ok leMinions.temp run function le_minions:minions/work/fert/grow with storage le_minions:stats fert
execute if score #fz_ok leMinions.temp matches 1 run scoreboard players remove @s leMinions.fert 1
execute if score #fz_ok leMinions.temp matches 1 run tag @s add leMinions.ui_dirty
