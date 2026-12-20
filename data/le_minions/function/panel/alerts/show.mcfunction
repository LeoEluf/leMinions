scoreboard players add @s leMinions.al_next 0
scoreboard players operation #wait leMinions.temp = @s leMinions.al_next
scoreboard players operation #wait leMinions.temp -= #now leMinions.temp
execute if score #wait leMinions.temp matches 1..40 run return run scoreboard players set #al_pending leMinions.temp 1
data modify storage le_minions:panel msg set value []
scoreboard players add @s leMinions.al_full 0
execute store result storage le_minions:panel part.n int 1 run scoreboard players get @s leMinions.al_full
execute if score @s leMinions.al_full matches 1.. run function le_minions:panel/alerts/part_full with storage le_minions:panel part
scoreboard players set @s leMinions.al_full 0
scoreboard players add @s leMinions.al_blk 0
execute store result storage le_minions:panel part.n int 1 run scoreboard players get @s leMinions.al_blk
execute if score @s leMinions.al_blk matches 1.. run function le_minions:panel/alerts/part_blk with storage le_minions:panel part
scoreboard players set @s leMinions.al_blk 0
scoreboard players add @s leMinions.al_exp 0
execute store result storage le_minions:panel part.n int 1 run scoreboard players get @s leMinions.al_exp
execute if score @s leMinions.al_exp matches 1.. run function le_minions:panel/alerts/part_exp with storage le_minions:panel part
scoreboard players set @s leMinions.al_exp 0
scoreboard players add @s leMinions.al_ev 0
execute store result storage le_minions:panel part.n int 1 run scoreboard players get @s leMinions.al_ev
execute if score @s leMinions.al_ev matches 1.. run function le_minions:panel/alerts/part_ev with storage le_minions:panel part
scoreboard players set @s leMinions.al_ev 0
title @s actionbar {nbt:"msg[]",storage:"le_minions:panel",interpret:true,separator:"  ·  "}
scoreboard players operation @s leMinions.al_next = #now leMinions.temp
scoreboard players add @s leMinions.al_next 40
tag @s remove leMinions.al
