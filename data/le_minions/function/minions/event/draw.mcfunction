# /random needs at least two values, so a chance of 1 skips the draw (guaranteed event).
scoreboard players set #event_roll leMinions.temp 1
$execute if score #event_max leMinions.temp matches 2.. store result score #event_roll leMinions.temp run random value 1..$(chance)
execute unless score #event_roll leMinions.temp matches 1 run return 0

# Silver milestone: the whole yield instead of half.
execute unless data entity @s data.leMinions.bonus.rare run scoreboard players operation #event_bonus leMinions.temp /= #2 leMinions.temp
execute if score #event_bonus leMinions.temp matches ..0 run scoreboard players set #event_bonus leMinions.temp 1
execute store result score #event_free leMinions.temp run data get entity @s data.leMinions.max_storage 1
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count 1
scoreboard players operation #event_free leMinions.temp -= #stock_used leMinions.temp
scoreboard players operation #event_bonus leMinions.temp < #event_free leMinions.temp
execute unless score #event_bonus leMinions.temp matches 1.. run return 0

execute store result storage le_minions:stats event.delta int 1 run scoreboard players get #event_bonus leMinions.temp
scoreboard players set #event_credited leMinions.temp 0
execute store result score #event_credited leMinions.temp run function le_minions:minions/storage/change with storage le_minions:stats event
execute unless score #event_credited leMinions.temp matches 1 run return 0
function le_minions:minions/event/feedback
