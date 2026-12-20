# Executor: minion marker. Argument: adv. Grants to the player recorded in leMinions.actor, if online.
execute unless score @s leMinions.actor matches 1.. run return 0
data modify storage le_minions:stats progress set value {}
$data modify storage le_minions:stats progress.adv set value "$(adv)"
execute store result storage le_minions:stats progress.id int 1 run scoreboard players get @s leMinions.actor
function le_minions:progress/actor_grant with storage le_minions:stats progress
