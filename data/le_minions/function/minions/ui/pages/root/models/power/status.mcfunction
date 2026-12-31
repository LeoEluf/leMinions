# Executor: minion marker that is turned on. One status line.
execute if data entity @s data.leMinions.display.storage_full run return run data modify storage le_minions:ui head_item.components.lore append value '§a● ON §8· §cStorage full'
execute if data entity @s data.leMinions{type:"6"} if data entity @s data.leMinions.display.space run return run data modify storage le_minions:ui head_item.components.lore append value '§a● ON §8· §eWaiting for water'
execute if data entity @s data.leMinions.display.space run return run data modify storage le_minions:ui head_item.components.lore append value '§a● ON §8· §eWaiting for work space'
execute if data entity @s data.leMinions.display.tree_wait run return run function le_minions:minions/ui/pages/root/models/power/status_wait with entity @s data.leMinions.display.tree_wait
execute unless entity @s[tag=leMinions.working] run return run data modify storage le_minions:ui head_item.components.lore append value '§a● ON §8· §cPaused'
data modify storage le_minions:ui head_item.components.lore append value '§a● ON §8· §aWorking'
