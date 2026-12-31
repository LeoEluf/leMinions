# Executor: minion marker. Argument: text, shown to the player who was moving it. The minion stays where it is.
scoreboard players operation #mv_who leMinions.temp = @s leMinions.move_by
$execute as @a if score @s leMinions.player_id = #mv_who leMinions.temp run title @s actionbar {text:"$(text)",color:"yellow"}
execute as @a if score @s leMinions.player_id = #mv_who leMinions.temp at @s run function le_minions:sound/toggle_off
function le_minions:minions/move/clear
