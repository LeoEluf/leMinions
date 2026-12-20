$data remove entity @s data.leMinions.hunt.mobs[{n:$(n)}]
data remove entity @s data.leMinions.hunt.need
$execute if entity @s[tag=leMinions.hunt_body] run function le_minions:minions/work/hunt/gone {n:$(n),effect:0}
