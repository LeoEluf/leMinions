# Executor: the player choosing the place, positioned at the eyes and facing where they look. The minion has leMinions.mv_now.
# One Shift press = one try: the key must be released before it counts, so walking into the mode while sneaking does nothing.
scoreboard players set #mv_go leMinions.temp 0
execute if entity @s[tag=leMinions.mv_ready] if predicate le_minions:shift run scoreboard players set #mv_go leMinions.temp 1
tag @s remove leMinions.mv_ready
execute unless predicate le_minions:shift run tag @s add leMinions.mv_ready
scoreboard players set #mv_hit leMinions.temp 0
scoreboard players set #mv_ray leMinions.temp 40
function le_minions:minions/move/ray
execute if score #mv_hit leMinions.temp matches 1 run return 1
execute if score #mv_go leMinions.temp matches 1 at @s run function le_minions:sound/deny
execute if score #mv_show leMinions.temp matches 0 run function le_minions:minions/move/bar {text:"§b⇄ Look at the new place"}
