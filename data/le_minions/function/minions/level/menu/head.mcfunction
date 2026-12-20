# Executor: minion marker building the head icon. Adds level, title, XP and the next reward.
execute unless data entity @s data.leMinions.level run return 0
data modify storage le_minions:ui level_text.level set from entity @s data.leMinions.level
data modify storage le_minions:ui level_text.xp set from entity @s data.leMinions.xp
execute if data entity @s data.leMinions{level:1} run data modify storage le_minions:ui level_text.title set value "Apprentice"
execute if data entity @s data.leMinions{level:1} run data modify storage le_minions:ui level_text.next_level set value 2
execute if data entity @s data.leMinions{level:1} run data modify storage le_minions:ui level_text.benefit set value "second storage slot"
execute if data entity @s data.leMinions{level:1} store result storage le_minions:ui level_text.next int 1 run scoreboard players get #xp_2 leMinions.temp
execute if data entity @s data.leMinions{level:2} run data modify storage le_minions:ui level_text.title set value "Worker"
execute if data entity @s data.leMinions{level:2} run data modify storage le_minions:ui level_text.next_level set value 3
execute if data entity @s data.leMinions{level:2} run data modify storage le_minions:ui level_text.benefit set value "second fuel slot"
execute if data entity @s data.leMinions{level:2} store result storage le_minions:ui level_text.next int 1 run scoreboard players get #xp_3 leMinions.temp
execute if data entity @s data.leMinions{level:3} run data modify storage le_minions:ui level_text.title set value "Experienced"
execute if data entity @s data.leMinions{level:3} run data modify storage le_minions:ui level_text.next_level set value 4
execute if data entity @s data.leMinions{level:3} run data modify storage le_minions:ui level_text.benefit set value "second upgrade slot"
execute if data entity @s data.leMinions{level:3} store result storage le_minions:ui level_text.next int 1 run scoreboard players get #xp_4 leMinions.temp
execute if data entity @s data.leMinions{level:4} run data modify storage le_minions:ui level_text.title set value "Veteran"
execute if data entity @s data.leMinions{level:4} run data modify storage le_minions:ui level_text.next_level set value 5
execute if data entity @s data.leMinions{level:4} run data modify storage le_minions:ui level_text.benefit set value "fastest work"
execute if data entity @s data.leMinions{level:4} store result storage le_minions:ui level_text.next int 1 run scoreboard players get #xp_5 leMinions.temp
execute if data entity @s data.leMinions{level:5} run data modify storage le_minions:ui level_text.title set value "Master"
execute unless data entity @s data.leMinions{level:5} run function le_minions:minions/level/menu/next with storage le_minions:ui level_text
execute if data entity @s data.leMinions{level:5} run function le_minions:minions/level/menu/max with storage le_minions:ui level_text
data remove storage le_minions:ui level_text
