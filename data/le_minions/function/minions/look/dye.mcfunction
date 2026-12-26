# Arguments: id (a dye). Clothes take its color and one dye is used up.
$execute unless data storage le_minions:stats look_dyes."$(id)" run return fail
$data modify storage le_minions:stats look.dye set from storage le_minions:stats look_dyes."$(id)"
execute store result score #look_new leMinions.temp run data get storage le_minions:stats look.dye.color
scoreboard players set #look_old leMinions.temp -1
execute if data entity @s data.leMinions.look.color store result score #look_old leMinions.temp run data get entity @s data.leMinions.look.color
execute if score #look_new leMinions.temp = #look_old leMinions.temp run return run title @a[tag=this_player,limit=1] actionbar {text:"The clothes already have this color.",color:"yellow"}
data modify entity @s data.leMinions.look.color set from storage le_minions:stats look.dye.color
data modify entity @s data.leMinions.look.dye set from storage le_minions:stats look.dye.name
return run function le_minions:minions/look/used
