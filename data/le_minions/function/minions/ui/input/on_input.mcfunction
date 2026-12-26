# A deposited real stack has no button token; ui/input/owner/find identifies the player by the icon it replaced.
# Without that evidence and with several players in reach, the stack stays recoverable in its original slot.
execute if data entity @s data.leMinions.ui.input_ambiguous run return 0
function le_minions:minions/ui/input/owner/find
execute if score #ui_claimants leMinions.temp matches 0 if score #ui_players leMinions.temp matches 2.. run data modify entity @s data.leMinions.ui.input_ambiguous set value 1b
execute if data entity @s data.leMinions.ui.input_ambiguous run tag @s add leMinions.ui_ambiguous
execute if data entity @s data.leMinions.ui.input_ambiguous run tellraw @a[tag=leMinions.reacher] {text:"! Take back your items. The minion could not identify who deposited them.",color:"yellow"}
execute if score #ui_claimants leMinions.temp matches 1 run tag @a[tag=leMinions.ui_claim] add this_player
execute if score #ui_claimants leMinions.temp matches 2.. run function le_minions:minions/ui/input/owner/split
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
tag @a[tag=leMinions.reacher] remove leMinions.reacher
data remove storage le_minions:ui owner
execute if data entity @s data.leMinions.ui.input_ambiguous run return 0

execute if entity @a[tag=this_player] if data entity @s data.leMinions.ui{page:"root"} run function le_minions:minions/ui/pages/root/models/upgrades/check

execute if data storage le_minions:ui in[0] as @a[tag=this_player,limit=1] at @s run function le_minions:sound/return_item
function le_minions:minions/ui/input/flush_input
function le_minions:minions/ui/refresh
tag @a[tag=this_player] remove this_player
