# Executor: minion marker. No message: only the name, if the world shows names.
data modify storage le_minions:stats disp.msg set value ""
scoreboard players set #disp_time leMinions.temp 0
function le_minions:minions/display/write
