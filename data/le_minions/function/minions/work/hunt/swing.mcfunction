# Arguments: x, y, z of the hunted mob. Same frames as a block being broken.
scoreboard players set @s leMinions.animation 15
tag @s remove leMinions.anim_place
tag @s add leMinions.anim_break
$data modify entity @s data.leMinions.animation.cmd set value "function le_minions:minions/animation/break {x: \"$(x)\", y: \"$(y)\", z: \"$(z)\"}"
