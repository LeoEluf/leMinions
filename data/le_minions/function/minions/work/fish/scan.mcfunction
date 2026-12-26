# Executor: fishing minion marker, at it. Lists the water cells in get_grid.harvest and sets #fish_water (cells found)
# and #fish_min (cells needed: one third of the area, 8 in the 5x5 and 16 in the 7x7).
data modify storage le_minions:stats get_grid set value {y:-1,harvest:[],criteria:{},check:"water",cell:"work/fish/cell"}
scoreboard players set #fish_water leMinions.temp 0
function le_minions:minions/work/area/scan
scoreboard players operation #fish_min leMinions.temp = #area_r leMinions.temp
scoreboard players operation #fish_min leMinions.temp *= #2 leMinions.temp
scoreboard players add #fish_min leMinions.temp 1
scoreboard players operation #fish_min leMinions.temp *= #fish_min leMinions.temp
scoreboard players remove #fish_min leMinions.temp 1
scoreboard players set #3 leMinions.temp 3
scoreboard players operation #fish_min leMinions.temp /= #3 leMinions.temp
