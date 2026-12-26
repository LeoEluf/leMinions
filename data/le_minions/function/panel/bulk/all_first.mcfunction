tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Pause All is active. Use Resume All.","color":"yellow"}]
execute if score #v leMinions.temp matches 421..426 run return run function le_minions:panel/page/families
function le_minions:panel/page/control
