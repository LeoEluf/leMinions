# Executor: minion marker. Placement help, at the top of the head. Argument: layout.
$data modify storage le_minions:ui help set value [$(layout)]
data modify storage le_minions:ui head_item.components.lore append from storage le_minions:ui help[]
data remove storage le_minions:ui help
