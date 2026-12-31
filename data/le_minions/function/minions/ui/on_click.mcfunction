# Arguments: the button of the committed mask (cmd, revision, minion_id, menu_page, menu_slot; optional rcmd and scmd).
# cmd: the whole icon was taken (left click; also the only click of touch screens). rcmd: right click (ui/right_click).
# scmd: the icon went straight to the inventory (Shift-click, number key).
# Every click acts by itself in the tick it is read: no button waits for a second click.
$execute unless data entity @s data.leMinions.ui{page:"$(menu_page)"} run return 0
$execute unless score @s leMinions.ui_revision matches $(revision) run return 0
$execute unless score @s leMinions.id matches $(minion_id) run return 0
$execute if data block ~ ~ ~ Items[{Slot:$(menu_slot)b}] run return run execute if data storage le_minions:ui click_button.rcmd run function le_minions:minions/ui/right_click with storage le_minions:ui click_button
function le_minions:minions/ui/get_player with storage le_minions:ui click_button
execute if data storage le_minions:ui click_button.scmd if entity @a[tag=this_player] run function le_minions:minions/ui/quick_click
function le_minions:minions/ui/run_click
