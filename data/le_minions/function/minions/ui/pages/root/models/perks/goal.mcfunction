# The next milestone and its prize.
data modify storage le_minions:ui goal set value {tier:"Bronze",id:"bronze"}
execute if score #ms_k leMinions.temp matches 2 run data modify storage le_minions:ui goal set value {tier:"Silver",id:"silver"}
execute if score #ms_k leMinions.temp matches 3 run data modify storage le_minions:ui goal set value {tier:"Gold",id:"gold"}
execute if score #ms_k leMinions.temp matches 4 run data modify storage le_minions:ui goal set value {tier:"Diamond",id:"diamond"}
execute if score #ms_k leMinions.temp matches 4 if data entity @s data.leMinions{type:"5"} run data modify storage le_minions:ui goal.id set value "diamond_mob"
execute store result storage le_minions:ui goal.at int 1 run scoreboard players get #ms_goal leMinions.temp
function le_minions:minions/ui/pages/root/models/perks/lookup with storage le_minions:ui goal
data modify storage le_minions:ui goal.text set from storage le_minions:ui perk.text
data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value ' '
function le_minions:minions/ui/pages/root/models/perks/goal_line with storage le_minions:ui goal
data remove storage le_minions:ui goal
data remove storage le_minions:ui perk
