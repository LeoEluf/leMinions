# Returns 1 when @s may change world options. Until an operator registers a manager (by running
# /function le_minions:admin), everyone may; afterwards only managers.
execute unless score .has_manager leMinions.config matches 1 run return 1
execute if entity @s[tag=leMinions.manager] run return 1
tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Only a manager can change world options. An operator becomes one with /function le_minions:admin.","color":"red"}]
return fail
