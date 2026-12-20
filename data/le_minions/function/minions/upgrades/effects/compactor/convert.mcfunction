# Arguments: from, to, size. Both changes happen in this same call; the block is added only after the removal succeeded.
scoreboard players set #compact leMinions.temp 0
$execute store result score #compact leMinions.temp run data get entity @s data.leMinions.stock[{id:"$(from)"}].count
$scoreboard players set #compact_size leMinions.temp $(size)
scoreboard players operation #compact leMinions.temp /= #compact_size leMinions.temp
execute unless score #compact leMinions.temp matches 1.. run return 0
scoreboard players operation #compact_take leMinions.temp = #compact leMinions.temp
scoreboard players operation #compact_take leMinions.temp *= #compact_size leMinions.temp
scoreboard players operation #compact_take leMinions.temp *= #-1 leMinions.temp
data modify storage le_minions:stats compact_change set value {}
$data modify storage le_minions:stats compact_change.id set value "$(from)"
execute store result storage le_minions:stats compact_change.delta int 1 run scoreboard players get #compact_take leMinions.temp
scoreboard players set #compact_done leMinions.temp 0
execute store result score #compact_done leMinions.temp run function le_minions:minions/storage/change with storage le_minions:stats compact_change
execute unless score #compact_done leMinions.temp matches 1 run return 0
$data modify storage le_minions:stats compact_change.id set value "$(to)"
execute store result storage le_minions:stats compact_change.delta int 1 run scoreboard players get #compact leMinions.temp
scoreboard players set #compact_done leMinions.temp 0
execute store result score #compact_done leMinions.temp run function le_minions:minions/storage/change with storage le_minions:stats compact_change
execute if score #compact_done leMinions.temp matches 1 run function le_minions:progress/nearby {adv:"compact_space"}

