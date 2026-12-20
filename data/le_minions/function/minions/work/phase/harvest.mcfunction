# Executor: minion marker in the harvest phase, with at least one target. Breaks one block and, when the
# occupancy is still two or more cells above drain_pct, a second distinct one. Each break is complete on its
# own (finish/break revalidates the block, removes it and credits it) before the next one starts.
# Blocks still to remove before reaching the drain level (rounded down).
scoreboard players operation #ph_batch leMinions.temp = #ph_low leMinions.temp
scoreboard players operation #ph_batch leMinions.temp /= #100 leMinions.temp
scoreboard players operation #ph_batch leMinions.temp *= #-1 leMinions.temp
scoreboard players operation #ph_batch leMinions.temp += #ph_full leMinions.temp

scoreboard players set #broke leMinions.temp 0
function le_minions:minions/work/get_work {list:"harvest",work:"break"}
execute unless score #broke leMinions.temp matches 1 run return 0
execute unless score #ph_batch leMinions.temp matches 2.. run return 0
# Full after the first product: the second block stays.
execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute unless score @s leMinions.capacity matches 1 run return 0

function le_minions:minions/work/phase/drop_cell with storage le_minions:stats final_block
scoreboard players set #broke leMinions.temp 0
function le_minions:minions/work/get_work {list:"harvest",work:"break"}
execute unless score #broke leMinions.temp matches 1 run return 0

# Two confirmed breaks: this round costs batch_time_pct of the current interval.
execute store result score @s leMinions.round_pct run data get storage le_minions:stats routine.batch_time_pct
scoreboard players operation @s leMinions.timer = @s leMinions.time_action
scoreboard players operation @s leMinions.timer *= @s leMinions.round_pct
scoreboard players operation @s leMinions.timer /= #100 leMinions.temp
