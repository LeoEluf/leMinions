# Executor: a player near a rare event; #now is set. Shown at once when the actionbar is free, counted otherwise.
scoreboard players add @s leMinions.al_next 0
execute if entity @s[tag=leMinions.al] run return run function le_minions:panel/alerts/add {k:"ev"}
scoreboard players operation #wait leMinions.temp = @s leMinions.al_next
scoreboard players operation #wait leMinions.temp -= #now leMinions.temp
execute if score #wait leMinions.temp matches 1..40 run return run function le_minions:panel/alerts/add {k:"ev"}
title @s actionbar [{text:"✦ ",color:"gold"},{nbt:"event.label",storage:"le_minions:stats",interpret:true,color:"gold"},{text:"! ",color:"gold"},{nbt:"event.name",storage:"le_minions:stats",interpret:true},{text:" +",color:"yellow"},{score:{name:"#event_bonus",objective:"leMinions.temp"},color:"yellow"}]
scoreboard players operation @s leMinions.al_next = #now leMinions.temp
scoreboard players add @s leMinions.al_next 40
