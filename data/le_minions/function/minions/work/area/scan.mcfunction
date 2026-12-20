# Executor: minion marker, at it. Runs minions/$(cell) once on every loaded cell of the area except the center.
# Inputs in storage le_minions:stats get_grid: y (layer), check (cell test), cell (function to run).
function le_minions:minions/work/area/radius
scoreboard players operation #area_min leMinions.temp = #area_r leMinions.temp
scoreboard players operation #area_min leMinions.temp *= #-1 leMinions.temp
execute store result storage le_minions:stats get_grid.min int 1 run scoreboard players get #area_min leMinions.temp
scoreboard players operation #area_dz leMinions.temp = #area_min leMinions.temp
# Another minion close enough to stand inside the area: empty cells then need an extra test.
scoreboard players set #area_near leMinions.temp 0
execute if entity @e[type=marker,tag=leMinions.minion,distance=0.5..9] run scoreboard players set #area_near leMinions.temp 1
function le_minions:minions/work/area/origin with storage le_minions:stats get_grid
