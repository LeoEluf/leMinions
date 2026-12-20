# Positioned at the west end of row #area_dz.
scoreboard players operation #area_dx leMinions.temp = #area_min leMinions.temp
function le_minions:minions/work/area/column
scoreboard players add #area_dz leMinions.temp 1
execute if score #area_dz leMinions.temp <= #area_r leMinions.temp positioned ~ ~ ~1 run function le_minions:minions/work/area/row
