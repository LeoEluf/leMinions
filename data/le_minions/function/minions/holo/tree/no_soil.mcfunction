scoreboard players set #holo_spot leMinions.temp 1
scoreboard players add #holo_red leMinions.temp 1
particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.0} ~ ~0.15 ~ 0.25 0 0.25 0 20 force @a[tag=leMinions.holo_viewer]
