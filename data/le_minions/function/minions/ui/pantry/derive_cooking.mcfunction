execute unless function le_minions:minions/upgrades/effects/cooking/active run return 0
data modify storage le_minions:stats pantry.add set value {}
data modify storage le_minions:stats loot_all set value []
data modify storage le_minions:stats loot_event set value {}
data modify storage le_minions:stats loot_event.item set from storage le_minions:stats pantry.queue[0].id
function le_minions:minions/upgrades/effects/cooking/apply
data modify storage le_minions:stats pantry.add.id set from storage le_minions:stats loot_event.item
function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
