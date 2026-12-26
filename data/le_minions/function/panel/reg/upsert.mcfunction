# Executor: minion marker at its position. Writes this minion's entry: identity, position and last known state.
# Called when the marker resyncs (first load, world option change), when its state changes and when the panel opens.
tag @s remove leMinions.reg_dirty
data modify storage le_minions:panel e set value {off:0b,peace:0b,hostile:0b,export:0b,live:1b,st:1,xs:0,level:1,items:0,max:64,dim:"other"}
execute store result storage le_minions:panel e.id int 1 run scoreboard players get @s leMinions.id
data modify storage le_minions:panel e.name set from entity @s data.leMinions.stats.name
execute if data entity @s data.leMinions{type:"1"} run data modify storage le_minions:panel e.fam set value 1
execute if data entity @s data.leMinions{type:"2"} run data modify storage le_minions:panel e.fam set value 2
execute if data entity @s data.leMinions{type:"3"} run data modify storage le_minions:panel e.fam set value 3
execute if data entity @s data.leMinions{type:"4"} run data modify storage le_minions:panel e.fam set value 4
execute if data entity @s data.leMinions{type:"5"} run data modify storage le_minions:panel e.fam set value 5
execute if data entity @s data.leMinions{type:"6"} run data modify storage le_minions:panel e.fam set value 6
execute store result storage le_minions:panel e.x int 1 run data get entity @s Pos[0]
execute store result storage le_minions:panel e.y int 1 run data get entity @s Pos[1]
execute store result storage le_minions:panel e.z int 1 run data get entity @s Pos[2]
execute if dimension minecraft:overworld run data modify storage le_minions:panel e.dim set value "overworld"
execute if dimension minecraft:the_nether run data modify storage le_minions:panel e.dim set value "the_nether"
execute if dimension minecraft:the_end run data modify storage le_minions:panel e.dim set value "the_end"
execute if data entity @s data.leMinions{power_off:1b} run data modify storage le_minions:panel e.off set value 1b
execute if data entity @s data.leMinions{peace_paused:1b} run data modify storage le_minions:panel e.peace set value 1b
execute if entity @s[tag=leMinions.hostile] run data modify storage le_minions:panel e.hostile set value 1b
execute if data entity @s data.leMinions{export_stock:1b} run data modify storage le_minions:panel e.export set value 1b
execute if score @s leMinions.xstate matches 1.. store result storage le_minions:panel e.xs int 1 run scoreboard players get @s leMinions.xstate
execute store result storage le_minions:panel e.level int 1 run data get entity @s data.leMinions.level
execute store result storage le_minions:panel e.items int 1 run data get entity @s data.leMinions.item_count
execute store result storage le_minions:panel e.max int 1 run data get entity @s data.leMinions.max_storage
execute if data entity @s data.leMinions.display.space run data modify storage le_minions:panel e.st set value 4
execute if data entity @s data.leMinions.display.tree_wait run data modify storage le_minions:panel e.st set value 4
execute if data entity @s data.leMinions.display.storage_full run data modify storage le_minions:panel e.st set value 3
execute store result storage le_minions:panel e.seen int 1 run time query gametime
function le_minions:panel/reg/put with storage le_minions:panel e
