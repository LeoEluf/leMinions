# Executor: minion marker. Arguments: slot (7, 16 or 25), shown (product on an automatic slot, or "").
# Order: automatic -> each product not pinned elsewhere -> automatic again.
execute as @p[tag=this_player] at @s run function le_minions:sound/toggle_on
tag @s add leMinions.ui_dirty
execute unless function le_minions:minions/upgrades/effects/pantry/active run return 0
function le_minions:minions/ui/pantry/candidates
$function le_minions:minions/ui/pantry/exclude {slot:"$(slot)"}
$data modify storage le_minions:stats pantry.shown set value "$(shown)"
$execute unless data entity @s data.leMinions.pantry.s$(slot) unless data storage le_minions:stats pantry{shown:""} run return run data modify entity @s data.leMinions.pantry.s$(slot) set value "$(shown)"
$execute unless data entity @s data.leMinions.pantry.s$(slot) run return run data modify entity @s data.leMinions.pantry.s$(slot) set from storage le_minions:stats pantry.cands[0].id
$data modify storage le_minions:stats pantry.current set from entity @s data.leMinions.pantry.s$(slot)
function le_minions:minions/ui/pantry/skip
$execute if data storage le_minions:stats pantry.cands[0] run return run data modify entity @s data.leMinions.pantry.s$(slot) set from storage le_minions:stats pantry.cands[0].id
$data remove entity @s data.leMinions.pantry.s$(slot)
execute unless data entity @s data.leMinions.pantry.s7 unless data entity @s data.leMinions.pantry.s16 unless data entity @s data.leMinions.pantry.s25 run data remove entity @s data.leMinions.pantry
