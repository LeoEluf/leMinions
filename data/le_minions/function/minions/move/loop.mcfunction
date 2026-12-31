# Executor: minion marker being moved, at its own position, every tick (tick.mcfunction).
scoreboard players remove @s leMinions.move 1
execute unless score @s leMinions.move matches 1.. run return run function le_minions:minions/move/cancel {text:"Time is up: the minion stays here"}
tag @a remove leMinions.mv_player
scoreboard players operation #mv_who leMinions.temp = @s leMinions.move_by
execute as @a if score @s leMinions.player_id = #mv_who leMinions.temp run tag @s add leMinions.mv_player
# The player left the game, went to another dimension or walked too far away.
execute unless entity @a[tag=leMinions.mv_player,distance=..48] run return run function le_minions:minions/move/cancel {text:"You went too far: the minion stays here"}
# Seconds left, and one preview every 4 ticks.
scoreboard players operation #mv_sec leMinions.temp = @s leMinions.move
scoreboard players add #mv_sec leMinions.temp 19
scoreboard players operation #mv_sec leMinions.temp /= #20 leMinions.temp
scoreboard players operation #mv_show leMinions.temp = @s leMinions.move
scoreboard players operation #mv_show leMinions.temp %= #4 leMinions.temp
tag @e[type=marker,tag=leMinions.mv_now] remove leMinions.mv_now
tag @s add leMinions.mv_now
execute as @a[tag=leMinions.mv_player,limit=1] at @s anchored eyes positioned ^ ^ ^ anchored feet run function le_minions:minions/move/aim
tag @s remove leMinions.mv_now
tag @a remove leMinions.mv_player
