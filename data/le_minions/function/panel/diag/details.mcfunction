scoreboard players operation #sel leMinions.temp = #v leMinions.temp
scoreboard players remove #sel leMinions.temp 200000
execute store result storage le_minions:panel pick.id int 1 run scoreboard players get #sel leMinions.temp
function le_minions:panel/reg/refresh
function le_minions:panel/diag/pick with storage le_minions:panel pick
tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Minion list / Details","color":"white","bold":true}]
tellraw @s ""
execute unless data storage le_minions:panel row run return run function le_minions:panel/diag/gone
function le_minions:panel/reg/eval
function le_minions:panel/diag/prepare
function le_minions:panel/diag/card with storage le_minions:panel row
function le_minions:sound/menu_page
