# Executor: minion marker, still at the old place; positioned at the bottom center of the new barrel cell, already validated.
# Everything happens in this call. The two steps that can fail come first; until then nothing was changed.
execute at @s if block ~ ~-1 ~ barrel positioned ~ ~-1 ~ unless function le_minions:minions/ui/input/return_unclaimed run return run function le_minions:minions/move/cancel {text:"Take your items out of the barrel first"}
scoreboard players set #mv_ok leMinions.temp 0
execute store success score #mv_ok leMinions.temp run setblock ~ ~ ~ minecraft:barrel[facing=up]
execute unless score #mv_ok leMinions.temp matches 1 run return run function le_minions:minions/move/cancel {text:"The barrel does not fit there"}
execute unless block ~ ~1 ~ minecraft:air run setblock ~ ~1 ~ minecraft:air

execute at @s run function le_minions:minions/move/leave
tp @s ~ ~1 ~
tp @e[type=armor_stand,tag=leMinions.mv_part] ~ ~1 ~
tp @e[type=text_display,tag=leMinions.mv_part] ~ ~2.3 ~
tag @e[tag=leMinions.mv_part] remove leMinions.mv_part

execute at @s run function le_minions:minions/move/arrive
return 1
