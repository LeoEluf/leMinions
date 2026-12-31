# Executor: minion marker. Returns how many level choices are waiting: levels already reached whose src is not in perks[].
# Nothing is stored, so existing minions, level jumps and eggs need no migration.
scoreboard players set #pending leMinions.temp 0
scoreboard players set #pk_v leMinions.temp 0
execute store result score #pk_v leMinions.temp run data get entity @s data.leMinions.level
execute if score #pk_v leMinions.temp matches 2.. unless data entity @s data.leMinions.perks[{src:"lv2"}] run scoreboard players add #pending leMinions.temp 1
execute if score #pk_v leMinions.temp matches 3.. unless data entity @s data.leMinions.perks[{src:"lv3"}] run scoreboard players add #pending leMinions.temp 1
execute if score #pk_v leMinions.temp matches 4.. unless data entity @s data.leMinions.perks[{src:"lv4"}] run scoreboard players add #pending leMinions.temp 1
execute if score #pk_v leMinions.temp matches 5.. unless data entity @s data.leMinions.perks[{src:"lv5"}] run scoreboard players add #pending leMinions.temp 1
return run scoreboard players get #pending leMinions.temp
