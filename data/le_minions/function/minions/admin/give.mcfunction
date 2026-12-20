# Run as a player: /function le_minions:minions/admin/give {type:"1",material:"dirt"}
execute unless entity @s[type=player] run return fail
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
execute in minecraft:overworld unless block 99999 -64 99999 minecraft:yellow_shulker_box run return fail
$execute unless data storage le_minions:stats admin.eggs."$(type)".$(material) run return fail
$function le_minions:minions/admin/egg with storage le_minions:stats admin.eggs."$(type)".$(material)
data remove storage le_minions:stats transfer_item
execute in overworld run data modify storage le_minions:stats transfer_item set from block 99999 -64 99999 Items[0]
data remove storage le_minions:stats transfer_item.Slot
execute in overworld run data remove block 99999 -64 99999 Items
execute unless data storage le_minions:stats transfer_item.id run return fail
function le_minions:minions/admin/deliver
return 1
