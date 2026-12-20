scoreboard players set #holo_spot leMinions.temp 1
scoreboard players add #holo_yellow leMinions.temp 1
particle minecraft:dust{color:[1.0,0.85,0.0],scale:1.0} ~ ~1 ~ 0.6 0.8 0.6 0 30 force @a[tag=leMinions.holo_viewer]
