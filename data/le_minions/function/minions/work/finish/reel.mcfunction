# Fishing minion: the catch goes straight to the stock. The next step casts again, whatever happened here.
data modify entity @s data.leMinions.fish.phase set value "cast"
$execute positioned ~$(x) ~$(y) ~$(z) run particle minecraft:fishing ~ ~1 ~ 0.25 0 0.25 0.05 12 normal @a[distance=..24,tag=!leMinions.part_off,tag=!leMinions.part_reduced]
$execute positioned ~$(x) ~$(y) ~$(z) run particle minecraft:splash ~ ~1.1 ~ 0.25 0.1 0.25 0 20 normal @a[distance=..24,tag=!leMinions.part_off,tag=!leMinions.part_reduced]
$execute positioned ~$(x) ~$(y) ~$(z) run particle minecraft:splash ~ ~1.1 ~ 0.25 0.1 0.25 0 5 normal @a[distance=..24,tag=leMinions.part_reduced]
function le_minions:minions/work/fish/catch
