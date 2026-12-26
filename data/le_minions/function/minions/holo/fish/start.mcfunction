# Executor: fishing minion marker. Green = water it can fish, red = no water there. #holo_red ends as 1 only when
# water is missing, so the shared legend and sounds do not complain about dry cells of a pond that is large enough.
function le_minions:minions/work/fish/scan
scoreboard players operation #holo_water leMinions.temp = #fish_water leMinions.temp
data modify storage le_minions:stats get_grid set value {y:-1,check:"water",cell:"holo/fish/cell"}
function le_minions:minions/work/area/scan
scoreboard players set #holo_red leMinions.temp 0
execute if score #holo_water leMinions.temp < #fish_min leMinions.temp run scoreboard players set #holo_red leMinions.temp 1
