# Executor: minion marker building the head icon. Click hint and command: the head turns the minion on and off.
data modify storage le_minions:ui head_item.components.lore append value ' '
execute if data entity @s data.leMinions{power_off:1b} run data modify storage le_minions:ui head_item.components.lore append value '§e▶ §7Click: turn on'
execute unless data entity @s data.leMinions{power_off:1b} if entity @s[tag=leMinions.bulk_off] run data modify storage le_minions:ui head_item.components.lore append value '§e▶ §7Click: also turn this one off'
execute unless data entity @s data.leMinions{power_off:1b} unless entity @s[tag=leMinions.bulk_off] run data modify storage le_minions:ui head_item.components.lore append value '§e▶ §7Click: turn off'
data modify storage le_minions:ui head_item.components."minecraft:custom_data".leMinions.cmd set value "execute positioned ~ ~1 ~ run function le_minions:minions/ui/action/toggle_power"
