tag @s remove leMinions.bulk_off
execute if data entity @s data.leMinions{power_off:1b} run return 0
tag @s remove leMinions.power_off
tag @s remove leMinions.warned
function le_minions:minions/animation/reset
execute if data entity @s data.leMinions.display.storage_full run function le_minions:minions/animation/idle
