data modify storage le_minions:stats pantry.add set value {}
$data modify storage le_minions:stats pantry.add.id set from storage le_minions:stats compact[{from:"$(id)"}].to
execute if data storage le_minions:stats pantry.add.id run function le_minions:minions/ui/pantry/add with storage le_minions:stats pantry.add
