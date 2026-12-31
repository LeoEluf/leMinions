# Leaves in pantry.last the candidate right before the current pin. None = the pin is the first one, or is gone.
execute unless data storage le_minions:stats pantry.cands[0] run return run data remove storage le_minions:stats pantry.last
data modify storage le_minions:stats pantry.cmp set from storage le_minions:stats pantry.current
execute store success score #diff leMinions.temp run data modify storage le_minions:stats pantry.cmp set from storage le_minions:stats pantry.cands[0].id
execute if score #diff leMinions.temp matches 0 run return 1
data modify storage le_minions:stats pantry.last set from storage le_minions:stats pantry.cands[0].id
data remove storage le_minions:stats pantry.cands[0]
return run function le_minions:minions/ui/pantry/before
