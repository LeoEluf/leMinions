# Executor: minion marker. The stock has more types than product slots: stock_display.entries holds the hidden ones.
data modify storage le_minions:ui more set value {}
execute store result storage le_minions:ui more.n int 1 run data get storage le_minions:ui stock_display.entries
data modify storage le_minions:ui more.id set from storage le_minions:ui stock_display.entries[0].id
execute store result score #icon_count leMinions.temp run data get storage le_minions:ui stock_display.entries[0].count 1
execute if score #icon_count leMinions.temp matches 65.. run scoreboard players set #icon_count leMinions.temp 64
execute store result storage le_minions:ui more.take int 1 run scoreboard players get #icon_count leMinions.temp
function le_minions:minions/ui/pages/root/models/items_display/more_item with storage le_minions:ui more
function le_minions:minions/ui/pages/root/models/items_display/more_lines
function le_minions:minions/ui/pages/root/models/items_display/more_end with storage le_minions:ui more
data remove storage le_minions:ui more
