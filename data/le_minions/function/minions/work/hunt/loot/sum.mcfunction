execute unless data storage le_minions:stats loot_queue[0] run return 0
execute store result score #loot_one leMinions.temp run data get storage le_minions:stats loot_queue[0].count 1
scoreboard players operation #loot_total leMinions.temp += #loot_one leMinions.temp
data remove storage le_minions:stats loot_queue[0]
function le_minions:minions/work/hunt/loot/sum
