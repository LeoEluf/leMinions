# Arguments: bag, cap.
execute unless score #h_up leMinions.temp matches 1.. run return run function le_minions:minions/ui/pages/root/models/minion_head/storage_bonus_only with storage le_minions:ui head.stat
$data modify storage le_minions:ui head_item.components.lore append value '§d   Bonuses +$(bag)'
