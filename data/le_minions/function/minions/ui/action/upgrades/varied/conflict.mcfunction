# Argument: id of the upgrade in the other slot.
$execute if data storage le_minions:stats varied.def{id:"$(id)"} run scoreboard players set #varied_conflict leMinions.temp 1
$execute if data storage le_minions:stats varied.def{incompatible:["$(id)"]} run scoreboard players set #varied_conflict leMinions.temp 1
# Only one area upgrade per minion, whatever the size.
$execute if data storage le_minions:stats areas.by_id.$(id) if data storage le_minions:stats varied.def{category:"area"} run scoreboard players set #varied_conflict leMinions.temp 1
