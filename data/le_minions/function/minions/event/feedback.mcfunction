# Executor: minion marker. #event_bonus items were added to its stock.
data modify storage le_minions:stats event.label set value "Rich vein"
execute if data entity @s data.leMinions{type:"2"} run data modify storage le_minions:stats event.label set value "Lucky dig"
execute if data entity @s data.leMinions{type:"3"} run data modify storage le_minions:stats event.label set value "Bountiful harvest"
execute if data entity @s data.leMinions{type:"4"} run data modify storage le_minions:stats event.label set value "Exceptional tree"
execute if data entity @s data.leMinions{type:"5"} run data modify storage le_minions:stats event.label set value "Prized quarry"
data modify storage le_minions:stats event.name set from entity @s data.leMinions.stats.name

# Local counter, shown in the menu's On/Off button. It stays with this placed minion only.
scoreboard players set #event_count leMinions.temp 0
execute store result score #event_count leMinions.temp run data get entity @s data.leMinions.rare_events
execute store result entity @s data.leMinions.rare_events int 1 run scoreboard players add #event_count leMinions.temp 1

function le_minions:progress/nearby {adv:"lucky_day"}
execute at @s run particle minecraft:wax_on ~ ~1 ~ 0.5 0.5 0.5 2 25
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.4 0.5 0.4 0 15
execute if score .sound leMinions.config matches 1 at @s run function le_minions:sound/rare_event
execute at @s run function le_minions:minions/event/display with storage le_minions:stats event
execute if score .events leMinions.config matches 1 at @s run title @a[distance=..16] actionbar [{text:"✦ ",color:"gold"},{nbt:"event.label",storage:"le_minions:stats",interpret:true,color:"gold"},{text:"! ",color:"gold"},{nbt:"event.name",storage:"le_minions:stats",interpret:true},{text:" +",color:"yellow"},{score:{name:"#event_bonus",objective:"leMinions.temp"},color:"yellow"}]
