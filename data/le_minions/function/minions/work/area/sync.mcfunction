# Executor: minion marker, after a varied upgrade changed. Sets data.leMinions.area from the installed upgrades.
# No area upgrade: the field is removed (base radius, no time bonus).
function le_minions:minions/work/area/radius
scoreboard players operation #area_old_r leMinions.temp = #area_r leMinions.temp
data modify storage le_minions:stats area_old set value {}
data modify storage le_minions:stats area_old set from entity @s data.leMinions.area
data remove entity @s data.leMinions.area
execute if data entity @s data.leMinions.ui.upgrades.19.id run function le_minions:minions/work/area/lookup with entity @s data.leMinions.ui.upgrades.19
execute if data entity @s data.leMinions.ui.upgrades.20.id run function le_minions:minions/work/area/lookup with entity @s data.leMinions.ui.upgrades.20
execute if data entity @s data.leMinions{type:"5"} if data entity @s data.leMinions.area.mob_time_pct run data modify entity @s data.leMinions.area.time_pct set from entity @s data.leMinions.area.mob_time_pct
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.area.fish_time_pct run data modify entity @s data.leMinions.area.time_pct set from entity @s data.leMinions.area.fish_time_pct
# Nothing about the area changed (another kind of upgrade): leave time and timer alone.
scoreboard players set #area_changed leMinions.temp 1
execute unless data entity @s data.leMinions.area if data storage le_minions:stats {area_old:{}} unless data storage le_minions:stats area_old.radius run scoreboard players set #area_changed leMinions.temp 0
execute if data entity @s data.leMinions.area store success score #area_changed leMinions.temp run data modify storage le_minions:stats area_old set from entity @s data.leMinions.area
execute if score #area_changed leMinions.temp matches 0 run return 0
function le_minions:minions/work/area/retime
function le_minions:minions/work/area/radius
execute if score #area_r leMinions.temp < #area_old_r leMinions.temp run scoreboard players reset @s leMinions.area_hold
execute if score #area_r leMinions.temp > #area_old_r leMinions.temp run function le_minions:minions/work/area/preview
