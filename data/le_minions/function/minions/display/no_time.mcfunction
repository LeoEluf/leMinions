# Executor: minion marker. Argument: text. Message that stays until another one replaces it.
# With text displays off only the name is written.
$data modify storage le_minions:stats disp.msg set value "$(text)"
execute unless score .text_display leMinions.config matches 1 run data modify storage le_minions:stats disp.msg set value ""
scoreboard players set #disp_time leMinions.temp 0
function le_minions:minions/display/write
