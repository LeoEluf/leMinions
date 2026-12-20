execute unless data storage le_minions:stats varied.list[0] run return fail
data modify storage le_minions:stats varied.cmp set from storage le_minions:stats varied.list[0].id
execute store success score #varied_diff leMinions.temp run data modify storage le_minions:stats varied.cmp set from storage le_minions:stats varied.uid
execute if score #varied_diff leMinions.temp matches 0 run data modify storage le_minions:stats varied.def set from storage le_minions:stats varied.list[0]
execute if score #varied_diff leMinions.temp matches 0 run return 1
data remove storage le_minions:stats varied.list[0]
return run function le_minions:minions/upgrades/item/lookup_next
