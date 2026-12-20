# Executor: minion marker. #slot_level decides which slots are open (not migrated yet = all open).
scoreboard players set #slot_level leMinions.temp 5
execute if data entity @s data.leMinions.level store result score #slot_level leMinions.temp run data get entity @s data.leMinions.level
