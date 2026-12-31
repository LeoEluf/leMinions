# Executor: player not yet checked for this edition. Someone carrying an older one is told once; nothing changes by itself.
# Whoever carries no book stays unchecked, so taking an old one out of a chest later still brings the notice.
execute store result score #book_got leMinions.temp run clear @s minecraft:written_book[minecraft:custom_data~{le_minions_handbook:{}}] 0
execute if score #book_got leMinions.temp matches 0 run return 0
scoreboard players operation @s leMinions.book_seen = #book_rev leMinions.temp
function le_minions:handbook/has
execute if score #book_cur leMinions.temp >= #book_got leMinions.temp run return 0
tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"There is a new edition of your Minion Handbook. ","color":"gray"},{"text":"Update it","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Same slot, same name. Any handbook you carry is updated."},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 16"}}]
