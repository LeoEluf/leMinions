scoreboard players set #icon_count leMinions.temp 0
$execute store result score #icon_count leMinions.temp run data get storage le_minions:ui stock_display.entries[{id:"$(id)"}].count 1
execute unless score #icon_count leMinions.temp matches 1.. run return run function le_minions:minions/ui/pantry/zero with storage le_minions:ui pantry_pin
$data modify storage le_minions:ui stock_icon set from storage le_minions:ui stock_display.entries[{id:"$(id)"}]
$data remove storage le_minions:ui stock_display.entries[{id:"$(id)"}]
data modify storage le_minions:ui stock_icon.slot set from storage le_minions:ui pantry_pin.slot
execute if score #icon_count leMinions.temp matches 65.. run scoreboard players set #icon_count leMinions.temp 64
execute store result storage le_minions:ui stock_icon.take int 1 run scoreboard players get #icon_count leMinions.temp
function le_minions:minions/ui/pages/root/models/items_display/set_item with storage le_minions:ui stock_icon
$data modify storage le_minions:ui mask[{Slot:$(slot)b}].components."minecraft:lore" insert 1 value '§8✔ Pinned here'
execute if data storage le_minions:ui pantry_edit run function le_minions:minions/ui/pantry/edit_icon with storage le_minions:ui stock_icon
