tellraw @s ["",{"text":"  ","color":"gray"},{"text":"That minion is no longer registered.","color":"yellow"}]
tellraw @s ""
tellraw @s ["",{"text":"‹","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Back to the minion list"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 6"}},{"text":"   ","color":"gray"},{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
