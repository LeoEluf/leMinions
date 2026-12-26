# Positioned at one cell, one block below the minion: draw at the surface.
execute if function le_minions:minions/work/fish/water run return run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.0} ~ ~1.1 ~ 0.2 0 0.2 0 5 force @a[tag=leMinions.holo_viewer]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.0} ~ ~1.1 ~ 0.2 0 0.2 0 5 force @a[tag=leMinions.holo_viewer]
