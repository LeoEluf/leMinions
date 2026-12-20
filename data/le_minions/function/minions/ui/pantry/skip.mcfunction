# Drops candidates up to and including the current pin.
execute unless data storage le_minions:stats pantry.cands[0] run return 0
data modify storage le_minions:stats pantry.cmp set from storage le_minions:stats pantry.current
execute store success score #diff leMinions.temp run data modify storage le_minions:stats pantry.cmp set from storage le_minions:stats pantry.cands[0].id
data remove storage le_minions:stats pantry.cands[0]
execute if score #diff leMinions.temp matches 0 run return 1
return run function le_minions:minions/ui/pantry/skip
