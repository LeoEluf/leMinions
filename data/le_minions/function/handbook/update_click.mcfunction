# Executor: the player who clicked "Update this book" (first page) or the chat notice: /trigger leMinions.config set 16.
function le_minions:handbook/update
execute if score #book_upd leMinions.temp matches 1.. run return run function le_minions:handbook/updated
execute if function le_minions:handbook/has run return run tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Your Minion Handbook is up to date.","color":"green"}]
tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Take the book into your inventory and click again.","color":"yellow"}]
