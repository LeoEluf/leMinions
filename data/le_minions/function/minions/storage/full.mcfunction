data modify entity @s data.leMinions.display.storage_full set value 1b
# A turned-off minion keeps its "Turned off" text; the full state shows again when it is turned on.
execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/animation/idle
execute if score .sound leMinions.config matches 1 unless entity @s[tag=leMinions.full_alerted] run function le_minions:sound/storage_full
tag @s add leMinions.full_alerted
function le_minions:minions/display/no_time {text: "§c✖ Storage full§r"}
function le_minions:minions/animation/idle
