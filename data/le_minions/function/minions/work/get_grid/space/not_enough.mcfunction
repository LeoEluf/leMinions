function le_minions:minions/display/no_time {text: "§c✖ Not enough space§r"}
execute unless entity @s[tag=leMinions.warned] run function le_minions:sound/warning
execute unless entity @s[tag=leMinions.warned] run function le_minions:panel/alerts/near {k:"blk"}
tag @s add leMinions.warned
tag @s add leMinions.reg_dirty
function le_minions:minions/animation/idle
data modify entity @s data.leMinions.display.space set value 1

