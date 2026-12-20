execute if function le_minions:minions/work/hunt/fit run return run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.0} ~ ~0.15 ~ 0.25 0 0.25 0 6 force @a[tag=leMinions.holo_viewer]
execute positioned ~ ~-1 ~ if function le_minions:minions/work/hunt/fit run return run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.0} ~ ~0.15 ~ 0.25 0 0.25 0 6 force @a[tag=leMinions.holo_viewer]
scoreboard players add #holo_yellow leMinions.temp 1
particle minecraft:dust{color:[1.0,0.85,0.0],scale:1.0} ~ ~0.5 ~ 0.2 0.2 0.2 0 6 force @a[tag=leMinions.holo_viewer]
