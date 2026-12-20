# Positioned at one cell. The center (minion and barrel) is skipped; unloaded cells are ignored.
execute unless score #area_dx leMinions.temp matches 0 if loaded ~ ~ ~ run function le_minions:minions/work/area/cell with storage le_minions:stats get_grid
execute if score #area_dx leMinions.temp matches 0 unless score #area_dz leMinions.temp matches 0 if loaded ~ ~ ~ run function le_minions:minions/work/area/cell with storage le_minions:stats get_grid
scoreboard players add #area_dx leMinions.temp 1
execute if score #area_dx leMinions.temp <= #area_r leMinions.temp positioned ~1 ~ ~ run function le_minions:minions/work/area/column
