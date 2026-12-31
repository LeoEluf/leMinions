# Products this minion can show: its own, the ones its upgrades turn them into, and whatever is stored.
data modify storage le_minions:stats pantry set value {cands:[]}
data modify storage le_minions:stats pantry.add set value {}
data modify storage le_minions:stats pantry.add.id set from entity @s data.leMinions.stats.item
execute if data storage le_minions:stats pantry.add.id run function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
data modify storage le_minions:stats pantry.add set value {}
execute if data entity @s data.leMinions{type:"4"} run data modify storage le_minions:stats pantry.add.id set from entity @s data.leMinions.stats.sapling
execute if data storage le_minions:stats pantry.add.id run function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
data modify storage le_minions:stats pantry.add set value {}
data modify storage le_minions:stats pantry.add.id set from entity @s data.leMinions.stats.secondary_item
execute if data storage le_minions:stats pantry.add.id run function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
data modify storage le_minions:stats pantry.add set value {}
data modify storage le_minions:stats pantry.add.id set from entity @s data.leMinions.stats.seed_item
execute if data storage le_minions:stats pantry.add.id run function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
execute if data entity @s data.leMinions{type:"3",material:"wheat"} run function le_minions:minions/ui/pantry/add {id:"wheat_seeds"}
execute if function le_minions:minions/upgrades/effects/fertilizer/active run function le_minions:minions/ui/pantry/add {id:"bone_meal"}
execute if data entity @s data.leMinions{type:"5"} run function le_minions:minions/ui/pantry/mob with entity @s data.leMinions
execute if data entity @s data.leMinions{type:"6"} run function le_minions:minions/ui/pantry/mob with entity @s data.leMinions
data modify storage le_minions:stats pantry.queue set from storage le_minions:stats pantry.cands
function le_minions:minions/ui/pantry/derive
# Compactor last, so smelted ingots can be packed too.
execute if function le_minions:minions/upgrades/effects/compactor/active run function le_minions:minions/ui/pantry/pack_all
data modify storage le_minions:stats pantry.queue set from entity @s data.leMinions.stock
function le_minions:minions/ui/pantry/add_queue
