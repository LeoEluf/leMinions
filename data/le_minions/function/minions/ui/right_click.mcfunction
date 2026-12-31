# Executor: minion marker, positioned at the barrel. Arguments: a button with rcmd whose icon is still in its slot.
# A right click leaves part of the icon in the slot and the rest on the cursor of that player. Dropping one with Q
# also leaves part of it, but with an empty cursor, so it does nothing. #click_count is the count that was drawn.
$execute store result score #click_left leMinions.temp run data get block ~ ~ ~ Items[{Slot:$(menu_slot)b}].count
scoreboard players operation #click_hand leMinions.temp = #click_count leMinions.temp
scoreboard players operation #click_hand leMinions.temp -= #click_left leMinions.temp
execute unless score #click_hand leMinions.temp matches 1.. run return 0
function le_minions:player/reach/tag_reachers
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
execute as @a[tag=leMinions.reacher] run function le_minions:minions/ui/right_claim with storage le_minions:ui click_button
execute store result score #ui_claimants leMinions.temp if entity @a[tag=leMinions.ui_claim]
execute if score #ui_claimants leMinions.temp matches 1 run tag @a[tag=leMinions.ui_claim] add this_player
tag @a[tag=leMinions.ui_claim] remove leMinions.ui_claim
tag @a[tag=leMinions.reacher] remove leMinions.reacher
execute unless entity @a[tag=this_player] run return 0
data modify storage le_minions:ui click_button.cmd set from storage le_minions:ui click_button.rcmd
function le_minions:minions/ui/run_click
