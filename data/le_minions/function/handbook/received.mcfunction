# Executor: player who just got the first copy.
advancement grant @s only le_minions:progress/handbook
tag @s remove leMinions.book_full
tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"You received the ","color":"gray"},{"text":"Minion Handbook","color":"aqua"},{"text":". Another copy: ","color":"gray"},{"text":"/trigger leMinions.config","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Open the settings panel"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}},{"text":", under More.","color":"gray"}]
