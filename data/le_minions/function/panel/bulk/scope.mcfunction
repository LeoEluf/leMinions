# Counts the entries covered by the action of @s (pend), loaded and not, and how many are paused now.
scoreboard players operation #code leMinions.temp = @s leMinions.pend
scoreboard players set #in_live leMinions.temp 0
scoreboard players set #in_far leMinions.temp 0
scoreboard players set #in_paused leMinions.temp 0
scoreboard players set #in_export leMinions.temp 0
execute if score #code leMinions.temp matches 400 run scoreboard players set #kind leMinions.temp 0
execute if score #code leMinions.temp matches 401 run scoreboard players set #kind leMinions.temp 0
execute if score #code leMinions.temp matches 402 run scoreboard players set #kind leMinions.temp 2
execute if score #code leMinions.temp matches 403 run scoreboard players set #kind leMinions.temp 2
execute if score #code leMinions.temp matches 404 run scoreboard players set #kind leMinions.temp 3
execute if score #code leMinions.temp matches 405 run scoreboard players set #kind leMinions.temp 3
execute if score #code leMinions.temp matches 411 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 421 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 412 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 422 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 413 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 423 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 414 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 424 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 415 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 416 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 425 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 426 run scoreboard players set #kind leMinions.temp 1
execute if score #code leMinions.temp matches 411 run scoreboard players set #arg leMinions.temp 1
execute if score #code leMinions.temp matches 421 run scoreboard players set #arg leMinions.temp 1
execute if score #code leMinions.temp matches 412 run scoreboard players set #arg leMinions.temp 2
execute if score #code leMinions.temp matches 422 run scoreboard players set #arg leMinions.temp 2
execute if score #code leMinions.temp matches 413 run scoreboard players set #arg leMinions.temp 3
execute if score #code leMinions.temp matches 423 run scoreboard players set #arg leMinions.temp 3
execute if score #code leMinions.temp matches 414 run scoreboard players set #arg leMinions.temp 4
execute if score #code leMinions.temp matches 424 run scoreboard players set #arg leMinions.temp 4
execute if score #code leMinions.temp matches 415 run scoreboard players set #arg leMinions.temp 5
execute if score #code leMinions.temp matches 416 run scoreboard players set #arg leMinions.temp 6
execute if score #code leMinions.temp matches 425 run scoreboard players set #arg leMinions.temp 5
execute if score #code leMinions.temp matches 426 run scoreboard players set #arg leMinions.temp 6
data modify storage le_minions:panel walk set value []
data modify storage le_minions:panel walk set from storage le_minions:registry list
function le_minions:panel/bulk/scope_next
