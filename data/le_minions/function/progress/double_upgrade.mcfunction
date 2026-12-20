# Executor: minion marker after a varied upgrade was stored. Needs two different ids on this marker.
execute unless data entity @s data.leMinions.ui.upgrades.19.id run return 0
execute unless data entity @s data.leMinions.ui.upgrades.20.id run return 0
data modify storage le_minions:stats progress_id set from entity @s data.leMinions.ui.upgrades.19.id
execute store success score #progress_differ leMinions.temp run data modify storage le_minions:stats progress_id set from entity @s data.leMinions.ui.upgrades.20.id
execute if score #progress_differ leMinions.temp matches 1 run advancement grant @a[tag=this_player,limit=1] only le_minions:progress/double_upgrade
