# Input: storage le_minions:ui stock_icon {id, count, slot}. take = what a click delivers (up to a stack); half = the
# larger half of it, the same number a right click puts on the cursor.
execute store result score #icon_count leMinions.temp run data get storage le_minions:ui stock_icon.count 1
execute if score #icon_count leMinions.temp matches 65.. run scoreboard players set #icon_count leMinions.temp 64
execute store result storage le_minions:ui stock_icon.take int 1 run scoreboard players get #icon_count leMinions.temp
scoreboard players add #icon_count leMinions.temp 1
scoreboard players operation #icon_count leMinions.temp /= #2 leMinions.temp
execute store result storage le_minions:ui stock_icon.half int 1 run scoreboard players get #icon_count leMinions.temp
function le_minions:minions/ui/pages/root/models/items_display/set_item with storage le_minions:ui stock_icon
