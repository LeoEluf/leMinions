# Executor: minion marker, while the menu is drawn. Pins live in data.leMinions.pantry.s7 / s16 / s25 (product ids).
# A pin only fixes where the product is shown: it reserves no space and filters no loot.
execute if data entity @s data.leMinions.ui{pantry_edit:1b} run data modify storage le_minions:ui pantry_edit set value 1b
data modify storage le_minions:ui stock_display.slots set value []
function le_minions:minions/ui/pantry/slot {slot:"7"}
function le_minions:minions/ui/pantry/slot {slot:"16"}
function le_minions:minions/ui/pantry/slot {slot:"25"}
function le_minions:minions/ui/pantry/button
