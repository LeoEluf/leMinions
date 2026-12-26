# The only slot layout; models below replace or prepend active controls.
function le_minions:minions/ui/pages/default_page

#Storage
function le_minions:minions/ui/pages/root/models/upgrades/storage/check {slot:"1",pos:"0"}
function le_minions:minions/ui/pages/root/models/upgrades/storage/check {slot:"2",pos:"1"}

#Fuel
function le_minions:minions/ui/pages/root/models/upgrades/fuel/check {slot:"10",pos:"9"}
function le_minions:minions/ui/pages/root/models/upgrades/fuel/check {slot:"11",pos:"10"}

#Upgrades
function le_minions:minions/ui/pages/root/models/upgrades/varied/check {slot:"19",pos:"18"}
function le_minions:minions/ui/pages/root/models/upgrades/varied/check {slot:"20",pos:"19"}
function le_minions:minions/level/slot/icons

#Head
data modify storage le_minions:ui mask[{Slot:4b}] set value {Slot:4b,id:"stick",components:{"item_model":"player_head","minecraft:custom_data":{leMinions:{empty:1b}},"minecraft:item_name":"§bMinion"}}
data modify storage le_minions:ui head.efficiency set from entity @s data.leMinions.efficiency
data modify storage le_minions:ui head.max_storage set from entity @s data.leMinions.max_storage
data modify storage le_minions:ui head.name set from entity @s data.leMinions.stats.name
data modify storage le_minions:ui head.layout set from entity @s data.leMinions.stats.layout
function le_minions:minions/ui/pages/root/models/minion_head/catalog with entity @s data.leMinions
execute if data entity @s data.leMinions{type:"1"} run data modify storage le_minions:ui head.tag set value "§8⛏ MINING"
execute if data entity @s data.leMinions{type:"2"} run data modify storage le_minions:ui head.tag set value "§8⛏ MINING"
execute if data entity @s data.leMinions{type:"3"} run data modify storage le_minions:ui head.tag set value "§8✿ FARMING"
execute if data entity @s data.leMinions{type:"4"} run data modify storage le_minions:ui head.tag set value "§8♣ TREE"
execute if data entity @s data.leMinions{type:"5"} run data modify storage le_minions:ui head.tag set value "§8⚔ MOB"
execute if data entity @s data.leMinions{type:"6"} run data modify storage le_minions:ui head.tag set value "§8≈ FISHING"
execute store result score #time_action leMinions.temp run data get entity @s data.leMinions.time_action 10
scoreboard players operation #time_action leMinions.temp /= #20 leMinions.temp
execute store result storage le_minions:ui head.time_action float 0.1 run scoreboard players get #time_action leMinions.temp
data modify storage le_minions:ui head.time_action_txt set string storage le_minions:ui head.time_action 0 -1
function le_minions:minions/ui/pages/root/models/minion_head/init with storage le_minions:ui head

#Holographic plan (slot 3)
data modify storage le_minions:ui mask[{Slot:3b}] set value {Slot:3b,id:"minecraft:stick",components:{"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/holo_plan"}},"minecraft:item_model":"minecraft:spyglass","minecraft:item_name":"§b◎ Holographic Plan","minecraft:lore":["§7Shows the work area for §f8s§7."," ","§a■ Green §7ready to work","§c■ Red §7no soil, support or water","§e■ Yellow §7something in the way"," ","§8Only you see the particles."," ","§e▶ §7Click: show area"]}}

#Power (slot 5): ON/OFF button with the status lines
function le_minions:minions/ui/pages/root/models/power/button

#Planting side (wood minions only; slot 22 is a filler icon for the other types)
execute if data entity @s data.leMinions{type:"4"} run function le_minions:minions/ui/pages/root/models/tree/side

#Stored mob experience (slot 13, mob minions only)
execute if data entity @s data.leMinions{type:"5"} run function le_minions:minions/ui/pages/root/models/mob_exp/button

#Appearance (slot 12)
function le_minions:minions/ui/pages/root/models/look/button

#Items Display (2x3 block: slots 6,7 / 15,16 / 24,25)
function le_minions:minions/ui/pages/root/models/items_display/start

#Storage Management
function le_minions:minions/ui/pages/root/models/storage_management/storage_controls

#Storage Summary
data modify storage le_minions:ui stock_summary set value {used:0,capacity:64}
data modify storage le_minions:ui stock_summary.used set from entity @s data.leMinions.item_count
data modify storage le_minions:ui stock_summary.capacity set from entity @s data.leMinions.max_storage
execute store result score #summary_free leMinions.temp run data get storage le_minions:ui stock_summary.capacity 1
execute store result score #summary_used leMinions.temp run data get storage le_minions:ui stock_summary.used 1
scoreboard players operation #summary_free leMinions.temp -= #summary_used leMinions.temp
execute if score #summary_free leMinions.temp matches ..0 run scoreboard players set #summary_free leMinions.temp 0
execute store result storage le_minions:ui stock_summary.free int 1 run scoreboard players get #summary_free leMinions.temp
# Bundle colour: red = empty, yellow = has items, lime = full.
data modify storage le_minions:ui stock_summary merge value {model:"yellow_bundle",title:"§e§l⬇ Collect All",state:"§e◐ Collecting",action:"§e▶ §7Click: collect all"}
execute if score #summary_used leMinions.temp matches ..0 run data modify storage le_minions:ui stock_summary merge value {model:"red_bundle",title:"§c§l⬇ Collect All",state:"§c✖ Empty",action:"§8Nothing to collect yet"}
execute if score #summary_used leMinions.temp matches 1.. if score #summary_free leMinions.temp matches 0 run data modify storage le_minions:ui stock_summary merge value {model:"lime_bundle",title:"§a§l⬇ Collect All",state:"§a✔ Storage full",action:"§e▶ §7Click: collect all"}
function le_minions:minions/ui/pages/root/models/storage_management/summary with storage le_minions:ui stock_summary
function le_minions:minions/ui/pages/root/models/storage_management/progress
data remove storage le_minions:ui stock_summary

#Remove Minion
data modify storage le_minions:ui mask[{Slot:26b}] set value {Slot:26b,id:"stick",components:{"minecraft:custom_data":{leMinions:{cmd:"execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/remove/start"}},"item_model":"barrier","minecraft:item_name":"§c✖ Pick Up Minion","minecraft:lore":["§7You get back everything."," ","§e▶ §7Click: pick up"]}}
