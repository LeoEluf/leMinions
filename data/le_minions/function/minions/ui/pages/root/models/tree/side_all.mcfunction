# Executor: wood minion marker in all-positions mode. One line per side, in button order (data.leMinions.trees.<side>).
data modify storage le_minions:ui mask[{Slot:13b}].components."minecraft:lore" append value '§7Each side has its own tree.'
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"north",name:"North"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"east",name:"East"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"south",name:"South"}
function le_minions:minions/ui/pages/root/models/tree/side_line {side:"west",name:"West"}
return run function le_minions:minions/ui/pages/root/models/tree/side_end
