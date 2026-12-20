# Executor: minion marker. Tags leMinions.hunt_target on the mob and hit box of mob n. Argument: n.
function le_minions:minions/work/hunt/mark
$execute as @e[tag=leMinions.hunt_mine,distance=..7] if score @s leMinions.hunt_n matches $(n) run tag @s add leMinions.hunt_target
