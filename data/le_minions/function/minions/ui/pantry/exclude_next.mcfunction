execute unless data storage le_minions:stats pantry.taken[0] run return 0
data modify storage le_minions:stats pantry.drop set value {}
data modify storage le_minions:stats pantry.drop.id set from storage le_minions:stats pantry.taken[0]
function le_minions:minions/ui/pantry/drop with storage le_minions:stats pantry.drop
data remove storage le_minions:stats pantry.taken[0]
function le_minions:minions/ui/pantry/exclude_next
