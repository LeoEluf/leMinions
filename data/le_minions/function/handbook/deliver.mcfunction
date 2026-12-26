# Executor: player. First copy. With a full inventory nothing is given or recorded: tells them once and tries again.
execute if function le_minions:handbook/give run return run function le_minions:handbook/received
execute unless entity @s[tag=leMinions.book_full] run tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Free one inventory slot to receive the ","color":"yellow"},{"text":"Minion Handbook","color":"aqua"},{"text":".","color":"yellow"}]
tag @s add leMinions.book_full
