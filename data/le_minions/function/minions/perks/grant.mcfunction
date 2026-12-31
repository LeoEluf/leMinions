# Executor: minion marker. Arguments: id (catalog), src (what earned it: "lv2" to "lv5", or a milestone). The only way to add a bonus.
# Each src pays once: a repeated click, /reload or a trip through the egg cannot add a second one. Returns 1 when added.
$execute unless data storage le_minions:stats perks.by_id.$(id) run return fail
$execute if data entity @s data.leMinions.perks[{src:"$(src)"}] run return fail
execute unless data entity @s data.leMinions.perks run data modify entity @s data.leMinions.perks set value []
$data modify entity @s data.leMinions.perks append value {id:"$(id)",src:"$(src)"}
function le_minions:minions/perks/apply
return 1
