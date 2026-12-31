# Executor: minion marker. Arguments: text, time (ticks). Then display/loop brings back the state of the minion.
$data modify storage le_minions:stats disp.msg set value '$(text)'
$scoreboard players set #disp_time leMinions.temp $(time)
execute unless score .text_display leMinions.config matches 1 run return run function le_minions:minions/display/state
function le_minions:minions/display/write
