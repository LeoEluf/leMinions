# Executor: wood minion marker, called by work/tree/chop after it found the highest log. Cuts every registered log
# that fits in the storage, in this single action. Arguments: storage le_minions:stats tree_args.
scoreboard players set #full_count leMinions.temp 0
scoreboard players set #full_last leMinions.temp 99
function le_minions:minions/upgrades/effects/full_tree_cut/loop with storage le_minions:stats tree_args
execute if score #full_count leMinions.temp matches 0 run return 0

execute store result entity @s data.leMinions.tree.next int 1 run scoreboard players get #tree_next leMinions.temp
function le_minions:minions/work/tree/waiting/clear_wait
function le_minions:minions/upgrades/effects/full_tree_cut/feedback with storage le_minions:stats tree_args
# Balance: this action stands for #full_count actions, so rest for half of the time saved.
scoreboard players operation #full_rest leMinions.temp = @s leMinions.time_action
scoreboard players remove #full_count leMinions.temp 1
scoreboard players operation #full_rest leMinions.temp *= #full_count leMinions.temp
scoreboard players operation #full_rest leMinions.temp /= #2 leMinions.temp
scoreboard players operation @s leMinions.timer += #full_rest leMinions.temp
# Leaves only after the minion itself cut the bottom log; a cycle with nothing left ends either way.
execute if score #full_last leMinions.temp matches ..0 run function le_minions:minions/upgrades/effects/full_tree_cut/leaves with storage le_minions:stats tree_args
execute if score #tree_next leMinions.temp matches ..-1 run function le_minions:minions/work/tree/end_cycle
return 1
