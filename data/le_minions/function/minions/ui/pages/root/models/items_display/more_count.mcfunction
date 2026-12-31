# Argument: id (chosen type).
$execute store result score #icon_count leMinions.temp run data get storage le_minions:ui stock_display.entries[{id:"$(id)"}].count 1
execute if score #icon_count leMinions.temp matches 65.. run scoreboard players set #icon_count leMinions.temp 64
execute store result storage le_minions:ui more.take int 1 run scoreboard players get #icon_count leMinions.temp
