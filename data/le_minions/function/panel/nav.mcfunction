# Executor: player. Opening any page abandons a pending confirmation (Cancel, Back, Home).
scoreboard players set @s leMinions.pend 0
execute if score #v leMinions.temp matches 2 run return run function le_minions:panel/page/help
execute if score #v leMinions.temp matches 3 run return run function le_minions:panel/page/control
execute if score #v leMinions.temp matches 101..103 run return run function le_minions:panel/page/visual
execute if score #v leMinions.temp matches 4 run return run function le_minions:panel/page/visual
execute if score #v leMinions.temp matches 100 run return run function le_minions:panel/page/sounds
execute if score #v leMinions.temp matches 5 run return run function le_minions:panel/page/sounds
execute if score #v leMinions.temp matches 104 run return run function le_minions:panel/page/alerts
execute if score #v leMinions.temp matches 11 run return run function le_minions:panel/page/alerts
execute if score #v leMinions.temp matches 6 run return run function le_minions:panel/diag/page
execute if score #v leMinions.temp matches 9 run return run function le_minions:panel/page/families
execute if score #v leMinions.temp matches 10 run return run function le_minions:panel/page/mobs
execute if score #v leMinions.temp matches 12 run return run function le_minions:panel/diag/filters
execute if score #v leMinions.temp matches 13 run return run function le_minions:panel/page/status
execute if score #v leMinions.temp matches 14 run return run function le_minions:panel/page/links
execute if score #v leMinions.temp matches 15 run return run function le_minions:handbook/request
execute if score #v leMinions.temp matches 16 run return run function le_minions:handbook/update_click
# 7: show problems · 8: view all minions.
execute if score #v leMinions.temp matches 7..8 run scoreboard players set @s leMinions.f_fam 0
execute if score #v leMinions.temp matches 7..8 run scoreboard players set @s leMinions.f_page 1
execute if score #v leMinions.temp matches 8 run scoreboard players set @s leMinions.f_state 0
execute if score #v leMinions.temp matches 7 run scoreboard players set @s leMinions.f_state 6
execute if score #v leMinions.temp matches 7..8 run return run function le_minions:panel/diag/page
function le_minions:panel/page/home
