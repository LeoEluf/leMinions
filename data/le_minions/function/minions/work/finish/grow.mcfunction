scoreboard players set #prep leMinions.temp 0
execute store result score #prep leMinions.temp run function le_minions:minions/work/finish/grow_apply with storage le_minions:stats final_block
execute if score #prep leMinions.temp matches 1.. run function le_minions:minions/level/effort
