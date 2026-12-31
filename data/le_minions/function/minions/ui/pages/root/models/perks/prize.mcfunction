# A milestone prize to receive: the lowest one first. One click takes it.
data modify storage le_minions:ui perk_show set value {n:1,id:"bronze",model:"copper_ingot"}
execute if score #ms_n leMinions.temp matches 2 run data modify storage le_minions:ui perk_show merge value {n:2,id:"silver",model:"iron_ingot"}
execute if score #ms_n leMinions.temp matches 3 run data modify storage le_minions:ui perk_show merge value {n:3,id:"gold",model:"gold_ingot"}
execute if score #ms_n leMinions.temp matches 4 run data modify storage le_minions:ui perk_show merge value {n:4,id:"diamond",model:"diamond"}
execute if score #ms_n leMinions.temp matches 4 if data entity @s data.leMinions{type:"5"} run data modify storage le_minions:ui perk_show.id set value "diamond_mob"
function le_minions:minions/ui/pages/root/models/perks/lookup with storage le_minions:ui perk_show
data modify storage le_minions:ui perk_show.name set from storage le_minions:ui perk.name
data modify storage le_minions:ui perk_show.text set from storage le_minions:ui perk.text
execute store result storage le_minions:ui perk_show.made int 1 run scoreboard players get #ms_made leMinions.temp
function le_minions:minions/ui/pages/root/models/perks/prize_item with storage le_minions:ui perk_show
execute if score #ms_pend leMinions.temp matches 2.. run data modify storage le_minions:ui mask[{Slot:14b}].components."minecraft:lore" append value '§8More prizes waiting'
data remove storage le_minions:ui perk
