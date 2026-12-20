# Positioned at one obstructing block (block corner of the trunk column, so ~ ~0.5 ~ is its center).
scoreboard players set #holo_spot leMinions.temp 1
scoreboard players add #holo_yellow leMinions.temp 1
particle minecraft:dust{color:[1.0,0.85,0.0],scale:1.0} ~ ~0.5 ~ 0.5 0.5 0.5 0 14 force @a[tag=leMinions.holo_viewer]
