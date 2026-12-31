# Stores the current cell, as offsets from the minion, in the list of its state.
scoreboard players set #grid_valid leMinions.temp 1
data modify storage le_minions:stats area_cur set value {x:0,y:0,z:0}
execute store result storage le_minions:stats area_cur.x int 1 run scoreboard players get #area_dx leMinions.temp
execute store result storage le_minions:stats area_cur.z int 1 run scoreboard players get #area_dz leMinions.temp
data modify storage le_minions:stats area_cur.y set from storage le_minions:stats get_grid.y
execute if score #cell leMinions.temp matches 1 run data modify storage le_minions:stats get_grid.place append from storage le_minions:stats area_cur
execute if score #cell leMinions.temp matches 2 run data modify storage le_minions:stats get_grid.harvest append from storage le_minions:stats area_cur
execute if score #cell leMinions.temp matches 3 run data modify storage le_minions:stats get_grid.till append from storage le_minions:stats area_cur
execute if score #cell leMinions.temp matches 4 if data storage le_minions:stats get_grid.criteria.grow2 run data modify storage le_minions:stats get_grid.grow append from storage le_minions:stats area_cur
execute if score #cell leMinions.temp matches 4 if score #fert_on leMinions.temp matches 1 unless data storage le_minions:stats get_grid.criteria.grow2 run data modify storage le_minions:stats get_grid.young append from storage le_minions:stats area_cur
