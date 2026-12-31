# Arguments: perk, base. The base time shows here only when no fuel or upgrade line showed it.
execute unless score #h_fuel leMinions.temp matches 1.. unless score #h_area leMinions.temp matches 1.. run return run function le_minions:minions/ui/pages/root/models/minion_head/time_bonus_only with storage le_minions:ui head.stat
$data modify storage le_minions:ui head_item.components.lore append value '§d   Bonuses −$(perk)'
