# Admin and test entry, run as a player:
# /function le_minions:minions/upgrades/item/give {id:"discard_seeds_saplings"}
execute unless score #transfer_ready leMinions.temp matches 1 run return fail
data modify storage le_minions:stats varied set value {}
$data modify storage le_minions:stats varied.uid set value "$(id)"
execute unless function le_minions:minions/upgrades/item/lookup run return fail
data modify storage le_minions:stats transfer_item set from storage le_minions:stats varied.def.item
data modify storage le_minions:stats transfer_item.count set value 1
tag @s add this_player
scoreboard players set #varied_given leMinions.temp 0
execute if function le_minions:minions/ui/give_stack run scoreboard players set #varied_given leMinions.temp 1
execute if score #varied_given leMinions.temp matches 0 at @s store success score #varied_given leMinions.temp run function le_minions:minions/item/drop
tag @s remove this_player
return run scoreboard players get #varied_given leMinions.temp
