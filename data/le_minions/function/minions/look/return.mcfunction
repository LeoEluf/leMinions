# Arguments: part (hat or tool). Gives the worn item back to this_player: an empty inventory slot, otherwise at their
# feet, otherwise above the barrel. It leaves the marker only after one of them is confirmed. Returns 1 when nothing is left.
$execute unless data entity @s data.leMinions.look.$(part) run return 1
$data modify storage le_minions:stats transfer_item set from entity @s data.leMinions.look.$(part)
scoreboard players set #look_back leMinions.temp 0
execute store result score #look_back leMinions.temp run function le_minions:minions/ui/give_stack
execute unless score #look_back leMinions.temp matches 1.. at @a[tag=this_player,limit=1] store result score #look_back leMinions.temp run function le_minions:minions/item/drop
execute unless score #look_back leMinions.temp matches 1.. at @s store result score #look_back leMinions.temp run function le_minions:minions/item/drop
execute unless score #look_back leMinions.temp matches 1.. run return fail
$data remove entity @s data.leMinions.look.$(part)
return 1
