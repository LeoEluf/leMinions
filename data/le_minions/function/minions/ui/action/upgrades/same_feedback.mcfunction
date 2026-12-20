# Executor: minion marker. The placed stack equals the installed upgrade: nothing is swapped, and the whole
# stack stays in the input queue, so ui/input/flush_input returns it (cursor, empty inventory slot, then feet).
execute as @a[tag=this_player,limit=1] at @s run function le_minions:sound/deny
title @a[tag=this_player,limit=1] actionbar {text:"! Already installed. Items returned.",color:"yellow"}
return 0
