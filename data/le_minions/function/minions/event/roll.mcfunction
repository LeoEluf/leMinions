# Executor: minion marker, right after storage/reward credited a productive action. One draw per action.
# Chance: 1 in #event_chance. Bonus: half of this action's primary yield, at least 1, never above the free space.
execute store result score #event_max leMinions.temp run scoreboard players get #event_chance leMinions.temp
execute unless score #event_max leMinions.temp matches 1.. run return 0
execute if data entity @s data.leMinions.bonus.event run function le_minions:minions/perks/event
function le_minions:minions/event/draw with storage le_minions:stats event
