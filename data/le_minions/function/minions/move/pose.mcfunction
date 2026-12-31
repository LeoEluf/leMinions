# Executor: minion marker. Standing, or sitting when it is off or waiting for something.
function le_minions:minions/animation/reset
execute if entity @s[tag=leMinions.power_off] run return run function le_minions:minions/animation/idle
execute if data entity @s data.leMinions.display.storage_full run return run function le_minions:minions/animation/idle
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/animation/idle
execute if data entity @s data.leMinions.display.space run function le_minions:minions/animation/idle
