scoreboard players operation #sel leMinions.temp = #v leMinions.temp
scoreboard players remove #sel leMinions.temp 300000
scoreboard players set #found leMinions.temp 0
tag @s add leMinions.locator
execute as @e[type=marker,tag=leMinions.minion] if score @s leMinions.id = #sel leMinions.temp run function le_minions:panel/locate/start
tag @s remove leMinions.locator
execute if score #found leMinions.temp matches 1 run return run function le_minions:sound/menu_page
execute store result storage le_minions:panel pick.id int 1 run scoreboard players get #sel leMinions.temp
function le_minions:panel/diag/pick with storage le_minions:panel pick
execute unless data storage le_minions:panel row run return run function le_minions:panel/diag/gone
tellraw @s ["",{"text":"[LeMinions] ","color":"#9FE2BF"},{"text":"Unloaded, nothing to mark. Last known: X ","color":"yellow"},{"nbt":"row.x","storage":"le_minions:panel","color":"white"},{"text":", Y ","color":"yellow"},{"nbt":"row.y","storage":"le_minions:panel","color":"white"},{"text":", Z ","color":"yellow"},{"nbt":"row.z","storage":"le_minions:panel","color":"white"}]
