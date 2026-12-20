# Turns the minion off. Timer, mobs[] and stock are kept; the player has to turn it on again.
scoreboard players operation @s leMinions.peace_seen = #peace_epoch leMinions.temp
execute if entity @s[tag=leMinions.removing] run return 0
execute if function le_minions:minions/work/hunt/loaded run function le_minions:minions/work/hunt/despawn
execute if data entity @s data.leMinions{power_off:1b} run return 0
tag @s add leMinions.reg_dirty
data modify entity @s data.leMinions.peace_paused set value 1b
data modify entity @s data.leMinions.power_off set value 1b
tag @s add leMinions.power_off
function le_minions:minions/animation/reset
function le_minions:minions/animation/idle
function le_minions:minions/display/no_time {text:"§c‖ Paused: Peaceful difficulty"}
tag @s add leMinions.ui_dirty
