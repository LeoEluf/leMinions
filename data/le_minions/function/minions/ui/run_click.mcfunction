# Executor: minion marker, positioned at the barrel. Runs click_button.cmd for this_player, whichever click chose it.
scoreboard players set #inv_cached leMinions.temp -1
# Any click answers or cancels an open confirmation (ui/confirm/).
execute if entity @a[tag=this_player] if entity @s[tag=leMinions.confirming] run function le_minions:minions/ui/confirm/clear
# Using the menu also opens the upgrade branches of this minion (players who placed theirs before 1.7).
execute if entity @a[tag=this_player,advancements={le_minions:upgrades/guide/workshop=false}] run tag @a[tag=this_player] add leMinions.branch
execute if entity @s[tag=leMinions.hunter] if entity @a[tag=this_player,advancements={le_minions:upgrades/guide/hunting=false}] run tag @a[tag=this_player] add leMinions.branch
execute if data entity @s data.leMinions{type:"1"} if entity @a[tag=this_player,advancements={le_minions:upgrades/guide/mining=false}] run tag @a[tag=this_player] add leMinions.branch
execute if entity @a[tag=this_player,advancements={le_minions:upgrades/guide/growing=false}] unless entity @s[tag=leMinions.hunter] unless data entity @s data.leMinions{type:"1"} unless data entity @s data.leMinions{type:"2"} unless data entity @s data.leMinions{type:"6"} run tag @a[tag=this_player] add leMinions.branch
execute if entity @a[tag=leMinions.branch] run function le_minions:progress/upgrades/branch
execute if entity @a[tag=this_player] run function le_minions:run_cmd with storage le_minions:ui click_button
tag @a[tag=this_player] remove this_player
