execute unless function le_minions:minions/upgrades/effects/smelter/active run return 0
data modify storage le_minions:stats pantry.add set value {}
data modify storage le_minions:stats reward set value {}
data modify storage le_minions:stats reward.id set from storage le_minions:stats pantry.queue[0].id
function le_minions:minions/upgrades/effects/smelter/apply
data modify storage le_minions:stats pantry.add.id set from storage le_minions:stats reward.id
function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
