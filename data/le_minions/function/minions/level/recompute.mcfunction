# Executor: minion marker, once per schema revision (minions/schema_gate). Raises the level earned by the
# stored XP under the current thresholds; the level never goes down and XP rises to its threshold (level/floor).
execute unless data entity @s data.leMinions.level run return 0
function le_minions:minions/level/reached
execute if score #lv_new leMinions.temp > #lv leMinions.temp run function le_minions:minions/level/up
function le_minions:minions/level/floor
