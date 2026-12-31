# Executor: wood minion marker. The five options of slot 23, one under the other.
execute store success score #tree_all leMinions.temp if data entity @s data.leMinions.wood{dir:"all"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"north",name:"North"}
execute if score #tree_all leMinions.temp matches 1 run function le_minions:minions/ui/pages/root/models/tree/side_state {side:"north"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"east",name:"East"}
execute if score #tree_all leMinions.temp matches 1 run function le_minions:minions/ui/pages/root/models/tree/side_state {side:"east"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"south",name:"South"}
execute if score #tree_all leMinions.temp matches 1 run function le_minions:minions/ui/pages/root/models/tree/side_state {side:"south"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"west",name:"West"}
execute if score #tree_all leMinions.temp matches 1 run function le_minions:minions/ui/pages/root/models/tree/side_state {side:"west"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"all",name:"All sides"}
data modify storage le_minions:ui mask[{Slot:23b}].components."minecraft:lore" append value ' '
