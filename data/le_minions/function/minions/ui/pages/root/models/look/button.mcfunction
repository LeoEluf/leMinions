# Executor: minion marker building the root mask. Slot 21: place a dye, hat or tool to change how the minion looks.
# Click: next option; right click: chosen option back to default; Shift-click: all of them.
data modify storage le_minions:ui mask[{Slot:21b}] set value {Slot:21b,id:"minecraft:stick",count:1,components:{"minecraft:item_model":"minecraft:leather_chestplate","minecraft:item_name":'§d✂ Appearance',"minecraft:lore":['§7Place a §fdye§7, §fhat§7, §ftool§7 or','§7renamed §fname tag§7 here.',' '],"minecraft:custom_data":{leMinions:{cmd:"function le_minions:minions/look/next_part",rcmd:"function le_minions:minions/look/remove_part",scmd:"function le_minions:minions/look/reset"}}}}
execute if data entity @s data.leMinions.look.color run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:dyed_color" set from entity @s data.leMinions.look.color
scoreboard players set #look_part leMinions.temp 0
execute if data entity @s data.leMinions.ui.look_part store result score #look_part leMinions.temp run data get entity @s data.leMinions.ui.look_part

function le_minions:minions/ui/pages/root/models/look/line {n:0,label:"Clothes"}
execute if data entity @s data.leMinions.look.color run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2] set value {text:"Custom",color:"green",italic:true}
execute if data entity @s data.leMinions.look.dye run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2].text set from entity @s data.leMinions.look.dye
function le_minions:minions/ui/pages/root/models/look/line {n:1,label:"Head"}
execute if data entity @s data.leMinions.look.hat run function le_minions:minions/ui/pages/root/models/look/item {part:"hat"}
function le_minions:minions/ui/pages/root/models/look/line {n:2,label:"Hand"}
execute if data entity @s data.leMinions.look.tool run function le_minions:minions/ui/pages/root/models/look/item {part:"tool"}

function le_minions:minions/ui/pages/root/models/look/line {n:3,label:"Name"}
execute if data entity @s data.leMinions.look.nick run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2] set value {text:"",color:"green",italic:true,extra:[""]}
execute if data entity @s data.leMinions.look.nick run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore"[-1].extra[2].extra[0] set from entity @s data.leMinions.look.nick

data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value ' '
data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value '§e▶ §7Click: cycle options'
execute if score #look_part leMinions.temp matches 0 if data entity @s data.leMinions.look.color run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value '§e▶ §7Right-click: reset §fClothes'
execute if score #look_part leMinions.temp matches 1 if data entity @s data.leMinions.look.hat run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value '§e▶ §7Right-click: take back §fHead'
execute if score #look_part leMinions.temp matches 2 if data entity @s data.leMinions.look.tool run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value '§e▶ §7Right-click: take back §fHand'
execute if score #look_part leMinions.temp matches 3 if data entity @s data.leMinions.look.nick run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value '§e▶ §7Right-click: reset §fName'
execute if data entity @s data.leMinions.look run data modify storage le_minions:ui mask[{Slot:21b}].components."minecraft:lore" append value '§e▶ §7Shift-click: reset all'
# A single unit when the marked option is already the default: right click then works like the left one.
execute if score #look_part leMinions.temp matches 0 if data entity @s data.leMinions.look.color run data modify storage le_minions:ui mask[{Slot:21b}].count set value 3
execute if score #look_part leMinions.temp matches 1 if data entity @s data.leMinions.look.hat run data modify storage le_minions:ui mask[{Slot:21b}].count set value 3
execute if score #look_part leMinions.temp matches 2 if data entity @s data.leMinions.look.tool run data modify storage le_minions:ui mask[{Slot:21b}].count set value 3
execute if score #look_part leMinions.temp matches 3 if data entity @s data.leMinions.look.nick run data modify storage le_minions:ui mask[{Slot:21b}].count set value 3
