# Executor: the player who used the panel button. Only this player is affected. One copy at a time in the inventory.
execute if function le_minions:handbook/has run return run tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"You already carry the Minion Handbook.","color":"yellow"}]
execute unless function le_minions:handbook/give run return run tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Your inventory is full. Free one slot and try again.","color":"red"}]
execute if entity @s[advancements={le_minions:progress/handbook=false}] run return run function le_minions:handbook/received
tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Here is another Minion Handbook.","color":"green"}]
function le_minions:sound/menu_page
