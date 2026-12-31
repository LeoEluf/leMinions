# Executor: minion marker, from level/apply, schema_gate and milestones/reached. What waits for a click on slot 14, as text above the minion:
# tag leMinions.choice = a level choice; tag leMinions.prize = a milestone prize. Also keeps the next milestone in the score leMinions.goal.
# The options of a choice are drawn only when somebody opens the menu (perks/offer/ensure).
function le_minions:minions/perks/pending
function le_minions:minions/milestones/read
scoreboard players reset @s leMinions.goal
execute if score #ms_goal leMinions.temp matches 1.. run scoreboard players operation @s leMinions.goal = #ms_goal leMinions.temp
scoreboard players set #sync leMinions.temp 0
execute if score #pending leMinions.temp matches 1.. unless entity @s[tag=leMinions.choice] run scoreboard players set #sync leMinions.temp 1
execute if score #pending leMinions.temp matches 0 if entity @s[tag=leMinions.choice] run scoreboard players set #sync leMinions.temp 1
execute if score #ms_pend leMinions.temp matches 1.. unless entity @s[tag=leMinions.prize] run scoreboard players set #sync leMinions.temp 1
execute if score #ms_pend leMinions.temp matches 0 if entity @s[tag=leMinions.prize] run scoreboard players set #sync leMinions.temp 1
execute if score #sync leMinions.temp matches 0 run return 0
tag @s remove leMinions.choice
execute if score #pending leMinions.temp matches 1.. run tag @s add leMinions.choice
tag @s remove leMinions.prize
execute if score #ms_pend leMinions.temp matches 1.. run tag @s add leMinions.prize
tag @s add leMinions.ui_dirty
function le_minions:minions/display/state
