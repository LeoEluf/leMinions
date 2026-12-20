# Operators (functions need permission): everyone may change world options again.
scoreboard players set .has_manager leMinions.config 0
tag @a remove leMinions.manager
tellraw @a ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"World options are open to everyone again.","color":"yellow"}]
