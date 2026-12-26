# Executor: fishing minion marker, when the cycle timer ends (capacity was checked by can_work).
# Steps alternate: cast, reel. Each takes half the action time, so there is one catch per action time.
# State: data.leMinions.fish = {phase:"cast"|"reel", x, y, z} (cell of the last cast).
execute unless function le_minions:minions/work/hunt/loaded run return run function le_minions:minions/work/finish
function le_minions:minions/work/fish/scan
execute if score #fish_water leMinions.temp < #fish_min leMinions.temp run return run function le_minions:minions/work/fish/dry
execute if data entity @s data.leMinions.display{space:1} run function le_minions:minions/work/get_grid/space/reset
data modify storage le_minions:stats get_grid.criteria set from entity @s data.leMinions.stats
scoreboard players set #fish_reel leMinions.temp 0
execute if data entity @s data.leMinions.fish{phase:"reel"} run scoreboard players set #fish_reel leMinions.temp 1
execute if score #fish_reel leMinions.temp matches 0 run function le_minions:minions/work/get_work {list:"harvest",work:"cast"}
execute if score #fish_reel leMinions.temp matches 1 run function le_minions:minions/work/fish/reel
function le_minions:minions/work/finish
scoreboard players operation @s leMinions.timer /= #2 leMinions.temp
tag @s add leMinions.ui_dirty
