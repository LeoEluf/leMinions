# Fishing minion: the line goes into the chosen water cell. Particles are decorative (panel, part_reduced/part_off).
$data modify entity @s data.leMinions.fish set value {phase:"reel",x:$(x),y:$(y),z:$(z)}
$execute positioned ~$(x) ~$(y) ~$(z) run particle minecraft:splash ~ ~1 ~ 0.1 0 0.1 0 8 normal @a[distance=..24,tag=!leMinions.part_off,tag=!leMinions.part_reduced]
$execute positioned ~$(x) ~$(y) ~$(z) run particle minecraft:splash ~ ~1 ~ 0.1 0 0.1 0 2 normal @a[distance=..24,tag=leMinions.part_reduced]
