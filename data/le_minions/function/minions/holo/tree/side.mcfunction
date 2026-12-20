# A side with a running cycle is already in use by its own tree: show the spot as fine and do not test the column.
$execute if data entity @s data.leMinions.tree{dir:"$(side)"} positioned ~$(x) ~ ~$(z) run return run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.0} ~ ~0.15 ~ 0.25 0 0.25 0 10 force @a[tag=leMinions.holo_viewer]
$execute if data entity @s data.leMinions.trees.$(side) positioned ~$(x) ~ ~$(z) run return run particle minecraft:dust{color:[0.1,1.0,0.2],scale:1.0} ~ ~0.15 ~ 0.25 0 0.25 0 10 force @a[tag=leMinions.holo_viewer]
$execute positioned ~$(x) ~ ~$(z) run function le_minions:minions/holo/tree/spot
