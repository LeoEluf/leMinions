# Rebuilds the message from the current state instead of copying the old text: it may have changed during the scan.
execute unless entity @s[tag=leMinions.holo_text] run return 0
tag @s remove leMinions.holo_text
# Clears the countdown even if text displays were disabled in the meantime.
function le_minions:minions/display/reset
execute if data entity @s data.leMinions.peace_paused run return run function le_minions:minions/display/no_time {text:"§c‖ Paused: Peaceful difficulty"}
execute if data entity @s data.leMinions{power_off:1b} run return run function le_minions:minions/display/no_time {text:"§c○ Turned off"}
execute if entity @s[tag=leMinions.bulk_off] run return run function le_minions:minions/display/no_time {text:"§6‖ Paused from panel"}
execute if data entity @s data.leMinions.display.storage_full run return run function le_minions:minions/display/no_time {text:"§c✖ Storage full§r"}
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/display/no_time with entity @s data.leMinions.display.tree_wait
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.display{space:1} at @s run function le_minions:minions/work/fish/scan
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/work/fish/dry_text
execute if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/display/no_time {text:"§c✖ Not enough space§r"}
