# Executor: minion marker. Numbers of the minion, under the placement help.
function le_minions:minions/ui/pages/root/models/minion_head/production
function le_minions:minions/ui/pages/root/models/minion_head/made
execute if data entity @s data.leMinions.bonus run function le_minions:minions/ui/pages/root/models/minion_head/bonuses
execute unless data entity @s data.leMinions{type:"4"} run function le_minions:minions/ui/pages/root/models/minion_head/area

execute if data entity @s data.leMinions{type:"5"} run function le_minions:minions/ui/pages/root/models/minion_head/mobs
execute if data entity @s data.leMinions{type:"6"} at @s run function le_minions:minions/ui/pages/root/models/minion_head/water

# Present only status values that actually exist on this minion.
execute if data entity @s data.leMinions.stats.level run data modify storage le_minions:ui head_item.components.lore append value '§7Level: §f?'
execute if data entity @s data.leMinions.stats.level store result score #head_level leMinions.temp run data get entity @s data.leMinions.stats.level 1
execute if data entity @s data.leMinions.stats.level store result storage le_minions:ui head.level int 1 run scoreboard players get #head_level leMinions.temp
execute if data entity @s data.leMinions.stats.level run function le_minions:minions/ui/pages/root/models/minion_head/head_level with storage le_minions:ui head

execute if entity @s[tag=leMinions.farmer] run function le_minions:minions/ui/pages/root/models/minion_head/fert
# Seed control only for crops with a distinct seed resource.
execute if data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/minion_head/seeds
execute if data entity @s data.leMinions{type:"3",material:"wheat"} unless data entity @s data.leMinions.stats.seed_item run function le_minions:minions/ui/pages/root/models/minion_head/seeds
