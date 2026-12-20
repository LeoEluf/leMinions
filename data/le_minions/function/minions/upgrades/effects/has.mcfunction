# Executor: minion marker. Returns 1 when the upgrade $(id) is installed in either varied slot.
$execute if data entity @s data.leMinions.ui.upgrades.19{id:"$(id)"} run return 1
$execute if data entity @s data.leMinions.ui.upgrades.20{id:"$(id)"} run return 1
return fail
