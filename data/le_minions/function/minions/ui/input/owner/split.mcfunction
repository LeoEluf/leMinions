# Executor: minion marker, positioned at the barrel. Two or more players deposited in the same tick.
# Nothing is installed: each stack goes back to the player holding the icon of its slot. A stack without
# an owner is dropped above the barrel (ui/input/return). Stacks that could not be returned stay in the queue.
data modify storage le_minions:ui owner_queue set from storage le_minions:ui in
data modify storage le_minions:ui owner_left set value []
title @a[tag=leMinions.ui_claim] actionbar {text:"! Two players used the minion at once. Items returned, try again.",color:"yellow"}
function le_minions:minions/ui/input/owner/split_next
data modify storage le_minions:ui in set from storage le_minions:ui owner_left
data remove storage le_minions:ui owner_left
data remove storage le_minions:ui owner_queue
