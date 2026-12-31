# Executor: minion marker. Click on slot 14. Arguments: id and src, written in the icon. A milestone has one prize, so there is nothing to confirm.
scoreboard players set #of_ok leMinions.temp 0
$execute store result score #of_ok leMinions.temp run function le_minions:minions/perks/grant {id:"$(id)",src:"$(src)"}
execute unless score #of_ok leMinions.temp matches 1 run return fail
$data modify storage le_minions:ui perk set from storage le_minions:stats perks.by_id.$(id)
function le_minions:minions/perks/cheer with storage le_minions:ui perk
data remove storage le_minions:ui perk
# The name above the minion gains its frame at the last one.
function le_minions:minions/display/state
return 1
