# 500-506 state filter · 510-516 family filter · 600+n page n.
execute if score #v leMinions.temp matches 500..506 run scoreboard players operation @s leMinions.f_state = #v leMinions.temp
execute if score #v leMinions.temp matches 500..506 run scoreboard players remove @s leMinions.f_state 500
execute if score #v leMinions.temp matches 510..516 run scoreboard players operation @s leMinions.f_fam = #v leMinions.temp
execute if score #v leMinions.temp matches 510..516 run scoreboard players remove @s leMinions.f_fam 510
execute if score #v leMinions.temp matches ..599 run scoreboard players set @s leMinions.f_page 1
execute if score #v leMinions.temp matches 600.. run scoreboard players operation @s leMinions.f_page = #v leMinions.temp
execute if score #v leMinions.temp matches 600.. run scoreboard players remove @s leMinions.f_page 600
execute if score #v leMinions.temp matches 600.. run return run function le_minions:panel/diag/page
function le_minions:panel/diag/filters
