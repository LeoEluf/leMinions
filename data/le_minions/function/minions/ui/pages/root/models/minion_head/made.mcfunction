# Executor: minion marker. Head view "stats": lifetime production and the measured rate.
data modify storage le_minions:ui made set value {total:0,rate:0}
execute store result storage le_minions:ui made.total int 1 run data get entity @s data.leMinions.made
function le_minions:minions/stats/rate_read
execute store result storage le_minions:ui made.rate int 1 run scoreboard players get #rate_hour leMinions.temp
function le_minions:minions/ui/pages/root/models/minion_head/made_line with storage le_minions:ui made
execute if score #rate_hour leMinions.temp matches ..-1 run data modify storage le_minions:ui head_item.components.lore append value '§a↻ Per hour: §7measuring...'
execute if score #rate_hour leMinions.temp matches 0.. run function le_minions:minions/ui/pages/root/models/minion_head/rate_line with storage le_minions:ui made
# Progress to the next milestone.
function le_minions:minions/milestones/read
execute if score #ms_goal leMinions.temp matches 1.. store result storage le_minions:ui made.goal int 1 run scoreboard players get #ms_goal leMinions.temp
execute if score #ms_goal leMinions.temp matches 1.. run function le_minions:minions/ui/pages/root/models/minion_head/milestone with storage le_minions:ui made
execute if score #ms_top leMinions.temp matches 4 run data modify storage le_minions:ui head_item.components.lore append value '§6✦ Milestones: §fall reached'
data remove storage le_minions:ui made
