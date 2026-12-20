# Credit follows the confirmed removal, one log at a time (same order as work/tree/cut).
$execute positioned ~$(x) ~$(next) ~$(z) if block ~ ~ ~ $(log_test) store success score #tree_cut leMinions.temp run setblock ~ ~ ~ minecraft:air
execute unless score #tree_cut leMinions.temp matches 1 run return 0
$particle minecraft:block{block_state:"$(log_test)"} ~$(x) ~$(next).5 ~$(z) 0.3 0.3 0.3 0 20 normal @a[tag=!leMinions.part_off,tag=!leMinions.part_reduced]
$particle minecraft:block{block_state:"$(log_test)"} ~$(x) ~$(next).5 ~$(z) 0.3 0.3 0.3 0 5 normal @a[tag=leMinions.part_reduced]
function le_minions:minions/storage/reward
scoreboard players add #full_count leMinions.temp 1
scoreboard players operation #full_last leMinions.temp = #tree_next leMinions.temp
scoreboard players remove #tree_next leMinions.temp 1
execute store result storage le_minions:stats tree_args.next int 1 run scoreboard players get #tree_next leMinions.temp
