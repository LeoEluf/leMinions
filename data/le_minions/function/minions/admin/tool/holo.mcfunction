# Executor: minion marker.
scoreboard players set #admin_found leMinions.temp 1
tag @a[tag=leMinions.admin_now] add this_player
function le_minions:minions/ui/action/holo_plan
tag @a[tag=leMinions.admin_now] remove this_player
