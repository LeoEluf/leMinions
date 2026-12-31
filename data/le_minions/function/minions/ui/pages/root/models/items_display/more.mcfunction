# Executor: minion marker. The stock has more types than product slots: stock_display.entries holds the hidden ones.
# Slot 17 lists them. Click moves the choice (data.leMinions.ui.more_sel, a product id); right click takes the chosen one.
data modify storage le_minions:ui more set value {}
execute store result storage le_minions:ui more.n int 1 run data get storage le_minions:ui stock_display.entries
data modify storage le_minions:ui more.first set from storage le_minions:ui stock_display.entries[0].id
data modify storage le_minions:ui more.id set from storage le_minions:ui more.first
data modify storage le_minions:ui more.next set from storage le_minions:ui more.first
data modify storage le_minions:ui more.sel set value ""
data modify storage le_minions:ui more.sel set from entity @s data.leMinions.ui.more_sel
function le_minions:minions/ui/pages/root/models/items_display/more_pick with storage le_minions:ui more
function le_minions:minions/ui/pages/root/models/items_display/more_count with storage le_minions:ui more
function le_minions:minions/ui/pages/root/models/items_display/more_item with storage le_minions:ui more
# 0 = the chosen line did not come yet, 1 = the next line is the one a click chooses, 2 = done.
scoreboard players set #more_step leMinions.temp 0
function le_minions:minions/ui/pages/root/models/items_display/more_lines
function le_minions:minions/ui/pages/root/models/items_display/more_end with storage le_minions:ui more
data remove storage le_minions:ui more
