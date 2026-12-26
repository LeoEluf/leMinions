# Arguments: part (hat or tool). The item worn before is given back first; if that fails, nothing changes.
scoreboard players set #look_ok leMinions.temp 0
$execute store result score #look_ok leMinions.temp run function le_minions:minions/look/return {part:"$(part)"}
execute unless score #look_ok leMinions.temp matches 1 run return fail
$data modify entity @s data.leMinions.look.$(part) set from storage le_minions:stats look.stack
$data remove entity @s data.leMinions.look.$(part).Slot
$data modify entity @s data.leMinions.look.$(part).count set value 1
return run function le_minions:minions/look/used
