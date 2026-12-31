# Executor: minion marker at its own position. Right click on the plan button: ends a running plan now.
execute unless entity @s[tag=leMinions.holo] run return run execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
scoreboard players set @s leMinions.holo 0
function le_minions:minions/holo/end
