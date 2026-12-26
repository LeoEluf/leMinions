# Positioned at one cell (work/area/scan). Same list format as work/get_grid/record.
execute unless function le_minions:minions/work/fish/water run return 0
scoreboard players add #fish_water leMinions.temp 1
data modify storage le_minions:stats area_cur set value {x:0,y:-1,z:0}
execute store result storage le_minions:stats area_cur.x int 1 run scoreboard players get #area_dx leMinions.temp
execute store result storage le_minions:stats area_cur.z int 1 run scoreboard players get #area_dz leMinions.temp
data modify storage le_minions:stats get_grid.harvest append from storage le_minions:stats area_cur
