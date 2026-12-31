# Slot 21, left click: chooses the part that a right click removes. data.leMinions.ui.look_part: absent = clothes, 1 = head, 2 = hand, 3 = name.
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_on
tag @s add leMinions.ui_dirty
execute if data entity @s data.leMinions.ui{look_part:3} run return run data remove entity @s data.leMinions.ui.look_part
execute if data entity @s data.leMinions.ui{look_part:2} run return run data modify entity @s data.leMinions.ui.look_part set value 3
execute if data entity @s data.leMinions.ui{look_part:1} run return run data modify entity @s data.leMinions.ui.look_part set value 2
data modify entity @s data.leMinions.ui.look_part set value 1
