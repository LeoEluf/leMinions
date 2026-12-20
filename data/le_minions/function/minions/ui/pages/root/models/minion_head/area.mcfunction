# Executor: minion marker. Grid minions show the side of their work area.
function le_minions:minions/work/area/radius
scoreboard players operation #area_r leMinions.temp *= #2 leMinions.temp
scoreboard players add #area_r leMinions.temp 1
data modify storage le_minions:ui area set value {}
execute store result storage le_minions:ui area.size int 1 run scoreboard players get #area_r leMinions.temp
data modify storage le_minions:ui area.phase set value ""
execute if data entity @s data.leMinions{work_phase:"prepare"} run data modify storage le_minions:ui area.phase set value " §8· §7Preparing"
execute if data entity @s data.leMinions{work_phase:"harvest"} run data modify storage le_minions:ui area.phase set value " §8· §7Harvesting"
function le_minions:minions/ui/pages/root/models/minion_head/area_line with storage le_minions:ui area
