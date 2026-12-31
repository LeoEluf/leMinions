# Slot 21, right click: the chosen part goes back to the catalog look. A hat or tool is returned; the dye and the name tag were used up.
scoreboard players set #look_part leMinions.temp 0
execute if data entity @s data.leMinions.ui.look_part store result score #look_part leMinions.temp run data get entity @s data.leMinions.ui.look_part
scoreboard players set #look_ok leMinions.temp 0
execute if score #look_part leMinions.temp matches 0 if data entity @s data.leMinions.look.color run scoreboard players set #look_ok leMinions.temp 1
execute if score #look_part leMinions.temp matches 0 if score #look_ok leMinions.temp matches 1 run data remove entity @s data.leMinions.look.dye
execute if score #look_part leMinions.temp matches 0 if score #look_ok leMinions.temp matches 1 run data remove entity @s data.leMinions.look.color
execute if score #look_part leMinions.temp matches 1 if data entity @s data.leMinions.look.hat store result score #look_ok leMinions.temp run function le_minions:minions/look/return {part:"hat"}
execute if score #look_part leMinions.temp matches 2 if data entity @s data.leMinions.look.tool store result score #look_ok leMinions.temp run function le_minions:minions/look/return {part:"tool"}
execute if score #look_part leMinions.temp matches 3 store success score #look_ok leMinions.temp run data remove entity @s data.leMinions.look.nick
execute unless score #look_ok leMinions.temp matches 1 run return run execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
execute unless data entity @s data.leMinions.look.color unless data entity @s data.leMinions.look.hat unless data entity @s data.leMinions.look.tool unless data entity @s data.leMinions.look.nick run data remove entity @s data.leMinions.look
execute at @s run function le_minions:minions/look/apply
execute if score #look_part leMinions.temp matches 3 run function le_minions:minions/display/state
tag @s add leMinions.ui_dirty
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/upgrade_remove
return 1
