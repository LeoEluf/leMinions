# Executor: minion marker. Ends the moving mode; the minion goes back to what it was doing, wherever it is now.
tag @s remove leMinions.moving
scoreboard players operation #mv_who leMinions.temp = @s leMinions.move_by
execute as @a if score @s leMinions.player_id = #mv_who leMinions.temp run tag @s remove leMinions.mv_ready
scoreboard players reset @s leMinions.move
scoreboard players reset @s leMinions.move_by
function le_minions:minions/move/pose
function le_minions:minions/display/state
tag @s add leMinions.ui_dirty
