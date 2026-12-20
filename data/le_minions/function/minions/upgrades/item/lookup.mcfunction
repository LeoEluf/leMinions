# Input: storage le_minions:stats varied.uid. Output: varied.def. Returns 1 when the id is in the catalog, otherwise fails.
# Compares values instead of using a macro, so an id read from an item never becomes part of a command.
data remove storage le_minions:stats varied.def
execute unless data storage le_minions:stats varied.uid run return fail
data modify storage le_minions:stats varied.list set from storage le_minions:stats upgrades.varied
return run function le_minions:minions/upgrades/item/lookup_next
