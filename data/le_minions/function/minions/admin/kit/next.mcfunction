execute unless data storage le_minions:stats admin_kit.queue[0] run return run function le_minions:minions/admin/kit/flush
function le_minions:minions/admin/egg with storage le_minions:stats admin_kit.queue[0]
data remove storage le_minions:stats admin_kit.queue[0]
data modify storage le_minions:stats admin_kit.box append value {slot:0,item:{}}
execute in overworld run data modify storage le_minions:stats admin_kit.box[-1].item set from block 99999 -64 99999 Items[0]
data remove storage le_minions:stats admin_kit.box[-1].item.Slot
execute in overworld run data remove block 99999 -64 99999 Items
execute store result score #kit_size leMinions.temp run data get storage le_minions:stats admin_kit.box
scoreboard players remove #kit_size leMinions.temp 1
execute store result storage le_minions:stats admin_kit.box[-1].slot int 1 run scoreboard players get #kit_size leMinions.temp
execute if score #kit_size leMinions.temp matches 26.. run function le_minions:minions/admin/kit/flush
function le_minions:minions/admin/kit/next
