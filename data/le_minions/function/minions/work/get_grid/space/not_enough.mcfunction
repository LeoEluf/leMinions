function le_minions:minions/display/no_time {text: "§c✖ Not enough space§r"}
execute if score .sound leMinions.config matches 1 unless entity @s[tag=leMinions.warned] run function le_minions:sound/warning
tag @s add leMinions.warned
function le_minions:minions/animation/idle
data modify entity @s data.leMinions.display.space set value 1

