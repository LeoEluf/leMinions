# Wood minions (type 4) use one planting point chosen in the menu instead of the 5 × 5 grid.
execute if data entity @s data.leMinions{type:"4"} run return run function le_minions:minions/work/tree/start
# Mob minions (type 5) have no grid: steps of spawning and hunting.
execute if data entity @s data.leMinions{type:"5"} run return run function le_minions:minions/work/hunt/step
# The fishing minion (type 6) only counts water: steps of casting and reeling.
execute if data entity @s data.leMinions{type:"6"} run return run function le_minions:minions/work/fish/step
function le_minions:minions/work/get_grid/start
execute if score #grid_valid leMinions.temp matches 0 run return 0
execute if data storage le_minions:stats get_grid{type:"3"} if score #fert_on leMinions.temp matches 1 run function le_minions:minions/work/fert/use
execute if data storage le_minions:stats get_grid{type:"3"} run return run function le_minions:minions/work/crop

# Types 1 and 2 place and break. choose_action draws between them only when both have a target.
function le_minions:minions/work/choose_action
