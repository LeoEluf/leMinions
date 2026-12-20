# Layer below the minion (types 1 and 2): draw on top of the cell, at ground level. Type 3: just above the soil.
scoreboard players add #holo_red leMinions.temp 1
execute unless data storage le_minions:stats get_grid{type:"3"} run particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.0} ~ ~1.1 ~ 0.2 0 0.2 0 5 force @a[tag=leMinions.holo_viewer]
execute if data storage le_minions:stats get_grid{type:"3"} run particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.0} ~ ~0.2 ~ 0.2 0 0.2 0 5 force @a[tag=leMinions.holo_viewer]
