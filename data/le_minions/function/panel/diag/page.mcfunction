function le_minions:panel/diag/defaults
function le_minions:panel/reg/refresh
execute if score @s leMinions.f_state matches 0 run data modify storage le_minions:panel flt.s set value "All"
execute if score @s leMinions.f_state matches 1 run data modify storage le_minions:panel flt.s set value "Working"
execute if score @s leMinions.f_state matches 2 run data modify storage le_minions:panel flt.s set value "Paused"
execute if score @s leMinions.f_state matches 3 run data modify storage le_minions:panel flt.s set value "Full"
execute if score @s leMinions.f_state matches 4 run data modify storage le_minions:panel flt.s set value "Blocked"
execute if score @s leMinions.f_state matches 5 run data modify storage le_minions:panel flt.s set value "Export"
execute if score @s leMinions.f_state matches 6 run data modify storage le_minions:panel flt.s set value "Problems"
execute if score @s leMinions.f_fam matches 0 run data modify storage le_minions:panel flt.f set value "All"
execute if score @s leMinions.f_fam matches 1 run data modify storage le_minions:panel flt.f set value "Mining"
execute if score @s leMinions.f_fam matches 2 run data modify storage le_minions:panel flt.f set value "Gravity"
execute if score @s leMinions.f_fam matches 3 run data modify storage le_minions:panel flt.f set value "Farming"
execute if score @s leMinions.f_fam matches 4 run data modify storage le_minions:panel flt.f set value "Trees"
execute if score @s leMinions.f_fam matches 5 run data modify storage le_minions:panel flt.f set value "Mobs"
execute if score @s leMinions.f_fam matches 6 run data modify storage le_minions:panel flt.f set value "Fishing"
tellraw @s ""
tellraw @s ["",{"text":"LeMinions","color":"#9FE2BF","bold":true},{"text":"  |  ","color":"dark_gray"},{"text":"Minion list","color":"white","bold":true}]
tellraw @s ""
tellraw @s ["",{"text":"Showing: ","color":"gray"},{"nbt":"flt.s","storage":"le_minions:panel","color":"white","interpret":true},{"text":" / ","color":"gray"},{"nbt":"flt.f","storage":"le_minions:panel","color":"white","interpret":true},{"text":"   ","color":"gray"},{"text":"Filters","color":"aqua","underlined":true,"hover_event":{"action":"show_text","value":"Choose state and family"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 12"}}]
tellraw @s ""
# One walk sorts the matches into problems and others; only the rows of the page are formatted.
data modify storage le_minions:panel hit_p set value []
data modify storage le_minions:panel hit_o set value []
scoreboard players set #total_m leMinions.temp 0
data modify storage le_minions:panel walk set value []
data modify storage le_minions:panel walk set from storage le_minions:registry list
function le_minions:panel/diag/next
scoreboard players operation #pages leMinions.temp = #total_m leMinions.temp
scoreboard players add #pages leMinions.temp 4
scoreboard players set #6 leMinions.temp 5
scoreboard players operation #pages leMinions.temp /= #6 leMinions.temp
execute if score #pages leMinions.temp matches ..0 run scoreboard players set #pages leMinions.temp 1
execute if score @s leMinions.f_page > #pages leMinions.temp run scoreboard players operation @s leMinions.f_page = #pages leMinions.temp
scoreboard players operation #skip leMinions.temp = @s leMinions.f_page
scoreboard players remove #skip leMinions.temp 1
scoreboard players operation #skip leMinions.temp *= #6 leMinions.temp
scoreboard players set #left leMinions.temp 5
execute if score #total_m leMinions.temp matches 0 run tellraw @s ["",{"text":"  ","color":"gray"},{"text":"No minions to show.","color":"gray","italic":true}]
# Problems first, then the rest.
data modify storage le_minions:panel walk set value []
data modify storage le_minions:panel walk set from storage le_minions:panel hit_p
data modify storage le_minions:panel walk append from storage le_minions:panel hit_o[]
function le_minions:panel/diag/print
scoreboard players operation #prev leMinions.temp = @s leMinions.f_page
scoreboard players add #prev leMinions.temp 599
scoreboard players operation #next leMinions.temp = @s leMinions.f_page
scoreboard players add #next leMinions.temp 601
execute store result storage le_minions:panel nav.prev int 1 run scoreboard players get #prev leMinions.temp
execute store result storage le_minions:panel nav.next int 1 run scoreboard players get #next leMinions.temp
scoreboard players operation #last leMinions.temp = #pages leMinions.temp
scoreboard players add #last leMinions.temp 600
execute store result storage le_minions:panel nav.last int 1 run scoreboard players get #last leMinions.temp
tellraw @s ""
function le_minions:panel/diag/footer with storage le_minions:panel nav
tellraw @s ""
tellraw @s ["",{"text":"⌂","color":"#FF7F50","bold":true,"hover_event":{"action":"show_text","value":"Home: the main menu"},"click_event":{"action":"run_command","command":"/trigger leMinions.config set 1"}}]
function le_minions:sound/menu_page
