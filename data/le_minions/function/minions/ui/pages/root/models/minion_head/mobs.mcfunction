# Executor: mob minion marker. Mobs alive, limit and the next step. The menu is rebuilt after every step.
function le_minions:minions/work/hunt/limit
function le_minions:minions/work/hunt/count
data modify storage le_minions:ui mobs set value {next:"spawn"}
execute if data entity @s data.leMinions.hunt{phase:"harvest"} run data modify storage le_minions:ui mobs.next set value "hunt"
execute store result storage le_minions:ui mobs.count int 1 run scoreboard players get #hunt_count leMinions.temp
execute store result storage le_minions:ui mobs.max int 1 run scoreboard players get #hunt_max leMinions.temp
function le_minions:minions/ui/pages/root/models/minion_head/mobs_line with storage le_minions:ui mobs
execute if data entity @s data.leMinions.hunt{stuck:1b} run data modify storage le_minions:ui head_item.components.lore append value '§c✖ No room for more mobs'
