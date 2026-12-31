# Executor: minion marker with bonus.yield, after the product of the action was credited. Input: storage le_minions:stats perk_in.id.
# One more unit of the same product, if the roll wins and there is room.
execute store result score #pk_v leMinions.temp run data get entity @s data.leMinions.bonus.yield
execute store result score #pk_roll leMinions.temp run random value 1..100
execute if score #pk_roll leMinions.temp > #pk_v leMinions.temp run return 0
execute store result score #pk_free leMinions.temp run data get entity @s data.leMinions.max_storage
execute store result score #stock_used leMinions.temp run data get entity @s data.leMinions.item_count
execute if score #stock_used leMinions.temp >= #pk_free leMinions.temp run return 0
data modify storage le_minions:stats perk_in.delta set value 1
return run function le_minions:minions/storage/change with storage le_minions:stats perk_in
