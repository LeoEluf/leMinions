data modify entity @s data.leMinions.display.storage_full set value 1b
tag @s add leMinions.reg_dirty
# A turned-off minion keeps its "Turned off" text; the full state shows again when it is turned on.
execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/animation/idle
execute unless entity @s[tag=leMinions.full_alerted] run function le_minions:sound/storage_full
execute unless entity @s[tag=leMinions.full_alerted] run function le_minions:panel/alerts/near {k:"full"}
tag @s add leMinions.full_alerted
function le_minions:minions/display/no_time {text: "§c✖ Storage full§r"}
function le_minions:minions/animation/idle
