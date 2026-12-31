# Executor: farming minion marker in range of a pulse. Accepts when it can work and holds fewer than 4 charges. #fz_from = charges still to offer.
execute unless score #fz_from leMinions.temp matches 1.. run return 0
execute if entity @s[tag=leMinions.power_off] run return 0
execute if entity @s[tag=leMinions.moving] run return 0
execute if entity @s[tag=leMinions.removing] run return 0
execute unless entity @s[tag=leMinions.working] run return 0
execute if score @s leMinions.capacity matches 0 run return 0
execute if score @s leMinions.fert matches 4.. run return 0
tag @s add leMinions.fert_in
scoreboard players remove #fz_from leMinions.temp 1
