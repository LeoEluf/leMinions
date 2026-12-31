# Executor: minion marker building the head icon (slot 4). First lines of the head: on, off or paused, and why.
execute if entity @s[tag=leMinions.bulk_off] unless data entity @s data.leMinions{power_off:1b} run data modify storage le_minions:ui head_item.components.lore append value '§6‖ Paused from the panel'
execute if entity @s[tag=leMinions.bulk_off] unless data entity @s data.leMinions{power_off:1b} run return run data modify storage le_minions:ui head_item.components.lore append value '§7Resume it in /trigger leMinions.config'
execute if entity @s[tag=leMinions.power_off] if data entity @s data.leMinions.peace_paused run return run data modify storage le_minions:ui head_item.components.lore append value '§c○ OFF §8· §cPeaceful difficulty'
execute if entity @s[tag=leMinions.power_off] run return run data modify storage le_minions:ui head_item.components.lore append value '§c○ OFF §8· §7No work, export or sounds'
function le_minions:minions/ui/pages/root/models/power/status
