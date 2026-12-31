data modify storage le_minions:stats get_grid set value {place:[],harvest:[],till:[],grow:[],young:[],criteria:{},check:"check"}
data modify storage le_minions:stats get_grid.y set from entity @s data.leMinions.pos.y
# Read the marker once per scan; the cell checks and select_block use these copies.
data modify storage le_minions:stats get_grid.criteria set from entity @s data.leMinions.stats
data modify storage le_minions:stats get_grid.type set from entity @s data.leMinions.type
# Last cell changed by place or break (types 1 and 2); absent on minions that have not acted since 2026-12-15.
data modify storage le_minions:stats get_grid.last set from entity @s data.leMinions.last_work
execute if data storage le_minions:stats get_grid{type:"1"} run data modify storage le_minions:stats get_grid.check set value "cell_1"
execute if data storage le_minions:stats get_grid{type:"2"} run data modify storage le_minions:stats get_grid.check set value "cell_2"
execute if data storage le_minions:stats get_grid{type:"3"} run data modify storage le_minions:stats get_grid.check set value "type_3"
# Growing plants are listed only for a minion with a Fertilizer charge.
scoreboard players set #fert_on leMinions.temp 0
execute if score @s leMinions.fert matches 1.. run scoreboard players set #fert_on leMinions.temp 1
scoreboard players set #grid_valid leMinions.temp 0
data modify storage le_minions:stats get_grid.cell set value "work/get_grid/cell"
function le_minions:minions/work/area/scan
function le_minions:minions/work/get_grid/end
