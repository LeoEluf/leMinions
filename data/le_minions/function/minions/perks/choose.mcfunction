# Executor: minion marker. Arguments: id and src, written in the confirmation icon of slot 14, so it always keeps what was on screen.
scoreboard players set #of_ok leMinions.temp 0
$execute store result score #of_ok leMinions.temp run function le_minions:minions/perks/grant {id:"$(id)",src:"$(src)"}
execute unless score #of_ok leMinions.temp matches 1 run return fail
data remove entity @s data.leMinions.offer
$data modify storage le_minions:ui perk set from storage le_minions:stats perks.by_id.$(id)
function le_minions:minions/perks/cheer with storage le_minions:ui perk
data remove storage le_minions:ui perk
return 1
