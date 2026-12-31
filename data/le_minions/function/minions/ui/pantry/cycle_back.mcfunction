# Executor: minion marker. Argument: slot (7, 16 or 25). Same order as pantry/cycle, one step back.
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_on
tag @s add leMinions.ui_dirty
execute unless function le_minions:minions/upgrades/effects/pantry/active run return 0
function le_minions:minions/ui/pantry/candidates
$function le_minions:minions/ui/pantry/exclude {slot:"$(slot)"}
$execute unless data entity @s data.leMinions.pantry.s$(slot) run return run data modify entity @s data.leMinions.pantry.s$(slot) set from storage le_minions:stats pantry.cands[-1].id
$data modify storage le_minions:stats pantry.current set from entity @s data.leMinions.pantry.s$(slot)
function le_minions:minions/ui/pantry/before
$execute if data storage le_minions:stats pantry.last run return run data modify entity @s data.leMinions.pantry.s$(slot) set from storage le_minions:stats pantry.last
$data remove entity @s data.leMinions.pantry.s$(slot)
execute unless data entity @s data.leMinions.pantry.s7 unless data entity @s data.leMinions.pantry.s16 unless data entity @s data.leMinions.pantry.s25 run data remove entity @s data.leMinions.pantry
