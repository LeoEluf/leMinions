# this_player took the whole icon. On the cursor it is a left click; in the offhand (F) it keeps acting as one.
execute if items entity @a[tag=this_player,limit=1] player.cursor *[minecraft:custom_data~{leMinions:{}}] run return 0
execute if items entity @a[tag=this_player,limit=1] weapon.offhand *[minecraft:custom_data~{leMinions:{}}] run return 0
data modify storage le_minions:ui click_button.cmd set from storage le_minions:ui click_button.scmd
