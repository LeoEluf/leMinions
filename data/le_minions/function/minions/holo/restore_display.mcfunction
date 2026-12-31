# Rebuilds the message from the current state instead of copying the old text: it may have changed during the scan.
execute unless entity @s[tag=leMinions.holo_text] run return 0
tag @s remove leMinions.holo_text
function le_minions:minions/display/state
