# Executor: minion marker. Rewrites the text above it from its current state: the reason it stopped, or only the name.
execute if entity @s[tag=leMinions.moving] run return run function le_minions:minions/display/no_time {text:"§b⇄ Moving"}
execute if data entity @s data.leMinions.peace_paused run return run function le_minions:minions/display/no_time {text:"§c‖ Paused: Peaceful difficulty"}
execute if data entity @s data.leMinions{power_off:1b} run return run function le_minions:minions/display/no_time {text:"§c○ Turned off"}
execute if entity @s[tag=leMinions.bulk_off] run return run function le_minions:minions/display/no_time {text:"§6‖ Paused from panel"}
execute if data entity @s data.leMinions.display.storage_full run return run function le_minions:minions/display/no_time {text:"§c✖ Storage full§r"}
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/display/no_time with entity @s data.leMinions.display.tree_wait
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.display{space:1} at @s run function le_minions:minions/work/fish/scan
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/work/fish/dry_text
execute if data entity @s data.leMinions.display{space:1} run return run function le_minions:minions/display/no_time {text:"§c✖ Not enough space§r"}
function le_minions:minions/display/reset
