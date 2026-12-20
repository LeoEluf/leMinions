# Executor: minion marker. Head view "help": only placement and work area. Argument: layout.
$data modify storage le_minions:ui help set value [$(layout)]
data modify storage le_minions:ui head_item.components.lore append from storage le_minions:ui help[]
data remove storage le_minions:ui help
