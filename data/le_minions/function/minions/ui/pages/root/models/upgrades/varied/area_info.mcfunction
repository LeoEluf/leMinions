# Current values of this minion, under the Wider Area description.
function le_minions:minions/work/area/radius
scoreboard players operation #info_side leMinions.temp = #area_r leMinions.temp
scoreboard players operation #info_side leMinions.temp *= #2 leMinions.temp
scoreboard players add #info_side leMinions.temp 1
scoreboard players set #info_cut leMinions.temp 100
execute store result score #info_pct leMinions.temp run data get entity @s data.leMinions.area.time_pct
execute if data entity @s data.leMinions.area.time_pct run scoreboard players operation #info_cut leMinions.temp -= #info_pct leMinions.temp
execute unless data entity @s data.leMinions.area.time_pct run scoreboard players set #info_cut leMinions.temp 0
$data modify storage le_minions:ui area_info set value {pos:"$(pos)"}
execute store result storage le_minions:ui area_info.side int 1 run scoreboard players get #info_side leMinions.temp
execute store result storage le_minions:ui area_info.cut int 1 run scoreboard players get #info_cut leMinions.temp
function le_minions:minions/ui/pages/root/models/upgrades/varied/area_line with storage le_minions:ui area_info
$execute if data entity @s data.leMinions{type:"5"} run function le_minions:minions/ui/pages/root/models/upgrades/varied/mob_info {pos:"$(pos)"}
