# Executor: minion marker. Argument v: 0 fine, 1 no valid container below, 2 destination full. Acts on changes only.
$execute if score @s leMinions.xstate matches $(v) run return 0
$scoreboard players set @s leMinions.xstate $(v)
tag @s add leMinions.reg_dirty
execute if score @s leMinions.xstate matches 1.. run function le_minions:panel/alerts/near {k:"exp"}
