# Executor: minion marker at its own position. Seconds left, on the text display above the minion.
# display/no_time does nothing while text displays are disabled; the tag records that the countdown was drawn.
execute unless score .text_display leMinions.config matches 1 run return 0
scoreboard players operation #holo_seconds leMinions.temp = @s leMinions.holo
scoreboard players add #holo_seconds leMinions.temp 19
scoreboard players operation #holo_seconds leMinions.temp /= #20 leMinions.temp
execute store result storage le_minions:stats holo.seconds int 1 run scoreboard players get #holo_seconds leMinions.temp
tag @s add leMinions.holo_text
function le_minions:minions/holo/countdown_text with storage le_minions:stats holo
