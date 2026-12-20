function le_minions:minions/work/hunt/limit
$data modify storage le_minions:ui mob_info set value {pos:"$(pos)"}
execute store result storage le_minions:ui mob_info.mobs int 1 run scoreboard players get #hunt_max leMinions.temp
function le_minions:minions/ui/pages/root/models/upgrades/varied/mob_line with storage le_minions:ui mob_info
