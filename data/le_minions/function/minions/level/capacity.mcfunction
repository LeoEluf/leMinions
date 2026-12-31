# Executor: minion marker. max_storage = level capacity + installed storage upgrades (slots 1 and 2) + bonuses (minions/perks/).
# Stock above the capacity is kept; storage/check pauses production until there is room.
function le_minions:minions/level/table
scoreboard players set #lv_part leMinions.temp 0
execute if data entity @s data.leMinions.ui.upgrades.1.storage store result score #lv_part leMinions.temp run data get entity @s data.leMinions.ui.upgrades.1.storage
scoreboard players operation #lv_cap leMinions.temp += #lv_part leMinions.temp
scoreboard players set #lv_part leMinions.temp 0
execute if data entity @s data.leMinions.ui.upgrades.2.storage store result score #lv_part leMinions.temp run data get entity @s data.leMinions.ui.upgrades.2.storage
scoreboard players operation #lv_cap leMinions.temp += #lv_part leMinions.temp
scoreboard players set #lv_part leMinions.temp 0
execute if data entity @s data.leMinions.bonus.storage store result score #lv_part leMinions.temp run data get entity @s data.leMinions.bonus.storage
scoreboard players operation #lv_cap leMinions.temp += #lv_part leMinions.temp
execute store result entity @s data.leMinions.max_storage int 1 run scoreboard players get #lv_cap leMinions.temp
scoreboard players reset @s leMinions.capacity
