# Same guards as a normal cut: room in the storage and the registered log still in place.
execute unless score @s leMinions.capacity matches 0..1 run function le_minions:minions/storage/check
execute unless score @s leMinions.capacity matches 1 run return 0
execute if score #tree_next leMinions.temp matches ..-1 run return 0
scoreboard players set #tree_found leMinions.temp 0
$execute positioned ~$(x) ~ ~$(z) store result score #tree_found leMinions.temp run function le_minions:minions/work/tree/find_log with storage le_minions:stats tree_args
execute unless score #tree_found leMinions.temp matches 1 run return 0
execute store result storage le_minions:stats tree_args.next int 1 run scoreboard players get #tree_next leMinions.temp
scoreboard players set #tree_cut leMinions.temp 0
function le_minions:minions/upgrades/effects/full_tree_cut/log with storage le_minions:stats tree_args
execute unless score #tree_cut leMinions.temp matches 1 run return 0
return run function le_minions:minions/upgrades/effects/full_tree_cut/loop with storage le_minions:stats tree_args
