# Types 1 to 3: the same work area layer and cell checks as work/get_grid, without queuing or changing anything.
data modify storage le_minions:stats get_grid set value {criteria:{},check:"check"}
data modify storage le_minions:stats get_grid.y set from entity @s data.leMinions.pos.y
data modify storage le_minions:stats get_grid.criteria set from entity @s data.leMinions.stats
data modify storage le_minions:stats get_grid.type set from entity @s data.leMinions.type
execute if data storage le_minions:stats get_grid{type:"1"} run data modify storage le_minions:stats get_grid.check set value "cell_1"
execute if data storage le_minions:stats get_grid{type:"2"} run data modify storage le_minions:stats get_grid.check set value "cell_2"
execute if data storage le_minions:stats get_grid{type:"3"} run data modify storage le_minions:stats get_grid.check set value "type_3"
data modify storage le_minions:stats get_grid.cell set value "holo/grid/cell"
function le_minions:minions/work/area/scan
