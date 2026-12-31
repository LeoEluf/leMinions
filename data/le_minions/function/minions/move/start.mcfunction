# Executor: minion marker at its own position; this_player clicked slot 12 (a new click restarts the time).
# Moving mode: tag leMinions.moving, leMinions.move = ticks left, leMinions.move_by = player_id of who is choosing the place.
# The minion stops working until the mode ends. Nothing changes in the world before move/go.
execute if entity @s[tag=leMinions.removing] run return fail
execute unless entity @a[tag=this_player] run return fail
execute if entity @s[tag=leMinions.holo] run function le_minions:minions/holo/end
execute as @a[tag=this_player,limit=1] run function le_minions:progress/player_id
scoreboard players operation #mv_who leMinions.temp = @a[tag=this_player,limit=1] leMinions.player_id
# One minion at a time per player.
execute as @e[type=marker,tag=leMinions.moving] if score @s leMinions.move_by = #mv_who leMinions.temp run function le_minions:minions/move/clear
scoreboard players operation @s leMinions.move_by = #mv_who leMinions.temp
scoreboard players set @s leMinions.move 600
tag @s add leMinions.moving
# Shift only counts after it was released once (move/aim).
tag @a[tag=this_player] remove leMinions.mv_ready
function le_minions:minions/animation/reset
function le_minions:minions/display/state
tag @s add leMinions.ui_dirty
tellraw @a[tag=this_player] ["",{text:"[LeMinions] ",color:"#9FE2BF"},{text:"Close the barrel, look at the new place and press ",color:"gray"},{text:"Shift",color:"yellow"},{text:". You have 30 seconds.",color:"gray"}]
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/toggle_on
