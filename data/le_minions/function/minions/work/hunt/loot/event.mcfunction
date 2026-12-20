# Arguments: item (primary product, from stats). The rare event follows the primary product, when this death gave some.
scoreboard players set #event_bonus leMinions.temp 0
$execute store result score #event_bonus leMinions.temp run data get storage le_minions:stats loot_all[{id:"minecraft:$(item)"}].count 1
execute unless score #event_bonus leMinions.temp matches 1.. run return 0
data modify storage le_minions:stats event set value {}
$data modify storage le_minions:stats event.id set value "$(item)"
execute store result storage le_minions:stats event.chance int 1 run scoreboard players get #event_chance leMinions.temp
function le_minions:minions/event/roll
