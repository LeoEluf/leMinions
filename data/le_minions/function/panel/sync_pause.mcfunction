# World pause reaches this minion. Its own on/off (data.leMinions.power_off) is not touched.
tag @s add leMinions.bulk_off
execute if entity @s[tag=leMinions.power_off] run return 0
tag @s add leMinions.power_off
function le_minions:minions/animation/reset
function le_minions:minions/animation/idle
