$execute unless data entity @s data.leMinions.pantry.s$(slot) run return run data modify storage le_minions:ui stock_display.slots append value $(slot)
$data modify storage le_minions:ui pantry_pin set value {slot:$(slot)}
$data modify storage le_minions:ui pantry_pin.id set from entity @s data.leMinions.pantry.s$(slot)
function le_minions:minions/ui/pantry/pinned with storage le_minions:ui pantry_pin
