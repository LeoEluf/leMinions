# DISABLED 2026-12-19: discarding seeds is now only the discard_seeds_saplings upgrade.
#data modify storage le_minions:ui head_item.components."minecraft:custom_data".leMinions.cmd set value "function le_minions:minions/ui/action/toggle_seeds"
execute if function le_minions:minions/upgrades/effects/discard_seeds_saplings/active run return run data modify storage le_minions:ui head_item.components.lore append value '§e✖ Seeds discarded by upgrade'
#execute unless data entity @s data.leMinions{ignore_seeds:1b} run data modify storage le_minions:ui head_item.components.lore append value '§a✔ Storing seeds §e▶ §7Click'
#execute if data entity @s data.leMinions{ignore_seeds:1b} run data modify storage le_minions:ui head_item.components.lore append value '§c✖ Seeds off §e▶ §7Click'
