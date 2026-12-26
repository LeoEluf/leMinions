# Executor: fishing minion marker, at it. Water found now and water needed.
function le_minions:minions/work/fish/scan
data modify storage le_minions:ui water set value {color:"a"}
execute if score #fish_water leMinions.temp < #fish_min leMinions.temp run data modify storage le_minions:ui water.color set value "c"
execute store result storage le_minions:ui water.n int 1 run scoreboard players get #fish_water leMinions.temp
execute store result storage le_minions:ui water.min int 1 run scoreboard players get #fish_min leMinions.temp
function le_minions:minions/ui/pages/root/models/minion_head/water_line with storage le_minions:ui water
data remove storage le_minions:ui water
