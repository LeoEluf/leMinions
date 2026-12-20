# say unable to spawn

execute unless entity @s[tag=leMinions.refunding] run function le_minions:sound/unable

tag @s add leMinions.refunding
scoreboard players set #delivery_result leMinions.temp 0
# The refunded egg keeps the level data of the egg that was used.
data modify storage le_minions:stats egg_progress set from entity @s data
execute store result score #delivery_result leMinions.temp run function le_minions:minions/item/spawn with entity @s data
execute unless score #delivery_result leMinions.temp matches 1.. run return fail

kill @s
