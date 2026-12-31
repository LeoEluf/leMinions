# Executor: wood minion marker (type 4) building the root mask. Slot 23 holds the planting-side control; for the other
# types it stays the invisible filler from ui/pages/default_page (mob minions use it for their XP).
data modify storage le_minions:ui tree_side set value {side:"North",icon:"minecraft:oak_sapling"}
execute if data entity @s data.leMinions.wood{dir:"east"} run data modify storage le_minions:ui tree_side.side set value "East"
execute if data entity @s data.leMinions.wood{dir:"south"} run data modify storage le_minions:ui tree_side.side set value "South"
execute if data entity @s data.leMinions.wood{dir:"west"} run data modify storage le_minions:ui tree_side.side set value "West"
execute if data entity @s data.leMinions.wood{dir:"all"} run data modify storage le_minions:ui tree_side.side set value "All sides"
execute if data entity @s data.leMinions.stats.sapling run data modify storage le_minions:ui tree_side.icon set from entity @s data.leMinions.stats.sapling
function le_minions:minions/ui/pages/root/models/tree/side_item with storage le_minions:ui tree_side

function le_minions:minions/ui/pages/root/models/tree/side_options
execute if score #tree_all leMinions.temp matches 1 run return run function le_minions:minions/ui/pages/root/models/tree/side_end
# Cycle status. A cycle on another side finishes there before the new side is used.
execute unless data entity @s data.leMinions.tree run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Cycle: §fwaiting to plant'
execute if data entity @s data.leMinions.tree{state:"sapling"} run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Cycle: §fsapling growing'
execute if data entity @s data.leMinions.tree{state:"tree"} run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7Cycle: §fharvesting logs'
data modify storage le_minions:ui tree_side.current set value ""
execute if data entity @s data.leMinions.tree.dir run data modify storage le_minions:ui tree_side.current set from entity @s data.leMinions.tree.dir
scoreboard players set #tree_side_diff leMinions.temp 0
execute if data entity @s data.leMinions.tree.dir store success score #tree_side_diff leMinions.temp run data modify storage le_minions:ui tree_side.current set from entity @s data.leMinions.wood.dir
execute if score #tree_side_diff leMinions.temp matches 1 run function le_minions:minions/ui/pages/root/models/tree/side_current with entity @s data.leMinions.tree
execute if function le_minions:minions/work/tree/parked run data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value '§7All-position trees finish first.'
function le_minions:minions/ui/pages/root/models/tree/side_end
