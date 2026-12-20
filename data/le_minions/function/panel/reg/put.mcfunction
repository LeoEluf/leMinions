# In place when the id is already listed (the list keeps install order), appended otherwise. At most 500 entries.
$execute if data storage le_minions:registry list[{id:$(id)}] run return run data modify storage le_minions:registry list[{id:$(id)}] set from storage le_minions:panel e
scoreboard players set #reg_n leMinions.temp 0
execute store result score #reg_n leMinions.temp run data get storage le_minions:registry list
execute if score #reg_n leMinions.temp matches ..499 run data modify storage le_minions:registry list append from storage le_minions:panel e
