# Not enough room: nothing is paid. The minion stays "full" until #loot_total slots are free (stats/block_count).
execute store result entity @s data.leMinions.hunt.need int 1 run scoreboard players get #loot_total leMinions.temp
scoreboard players reset @s leMinions.capacity
function le_minions:minions/storage/check
title @a[tag=leMinions.striker] actionbar {text:"Storage full: collect the items first",color:"red"}
return fail
